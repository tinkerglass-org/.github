#!/usr/bin/env python3
"""One-way mirror of a GitHub organization to a Codeberg (Forgejo) organization.

Per repository: git branches and tags (removed ones are pruned), description and topics,
labels, issues and pull requests (as issues), their comments, and published releases with
assets. GitHub is the source of truth; everything on the Codeberg side is overwritten.

Issues, PRs and comments are matched by an invisible marker (`<!-- gh-mirror ... -->`) at
the end of the mirrored body, so the run is stateless and idempotent. Pull requests become
issues labelled `pull-request` (and `merged`): Forgejo cannot create a PR without its
branches.

Environment: GITHUB_TOKEN (read access to the org's repositories, issues, PRs),
CODEBERG_TOKEN (write access to the target org), optional MIRROR_PRIVATE=true and
EXCLUDE=name,name, CODEBERG_URL (default https://codeberg.org).
"""

import argparse
import base64
import os
import re
import subprocess
import sys
import tempfile
import time

import requests

GITHUB_API = "https://api.github.com"
CODEBERG = os.environ.get("CODEBERG_URL", "https://codeberg.org")
MARKER = re.compile(r"<!-- gh-mirror key=(\S+) rev=(\S+) -->\s*$")
MENTION = re.compile(r"(?<![\w`/])@(?=[A-Za-z0-9])")
PR_LABELS = {"pull-request": "1d76db", "merged": "6f42c1"}


def log(msg):
    print(msg, flush=True)


class Api:
    def __init__(self, base, headers):
        self.base = base
        self.session = requests.Session()
        self.session.headers.update(headers)

    def request(self, method, path, **kw):
        url = path if path.startswith("http") else self.base + path
        for attempt in range(6):
            try:
                r = self.session.request(method, url, timeout=300, **kw)
            except (requests.ConnectionError, requests.Timeout):
                time.sleep(2**attempt)
                continue
            limited = r.status_code == 429 or (
                r.status_code == 403 and r.headers.get("x-ratelimit-remaining") == "0"
            )
            if limited or r.status_code >= 500:
                wait = r.headers.get("retry-after")
                reset = r.headers.get("x-ratelimit-reset")
                if wait:
                    delay = int(wait)
                elif limited and reset:
                    delay = max(int(reset) - time.time(), 1)
                else:
                    delay = 2**attempt
                time.sleep(min(delay, 900))
                continue
            return r
        return r

    def call(self, method, path, **kw):
        r = self.request(method, path, **kw)
        if not r.ok:
            raise RuntimeError(f"{method} {path}: {r.status_code} {r.text[:300]}")
        return r

    def get(self, path, **kw):
        return self.call("GET", path, **kw).json()

    def pages(self, path, **params):
        url = path
        while url:
            r = self.call("GET", url, params=params)
            yield from r.json()
            url = r.links.get("next", {}).get("url")
            params = {}


def mention_safe(text):
    return MENTION.sub("@\u200b", text or "")


def user_link(user):
    login = (user or {}).get("login", "ghost")
    return f"[@{login}](https://github.com/{login})"


def marker(key, rev):
    return f"<!-- gh-mirror key={key} rev={rev} -->"


def parse_marker(body):
    m = MARKER.search(body or "")
    return (m.group(1), m.group(2)) if m else (None, None)


def git(args, cwd, env):
    r = subprocess.run(["git", *args], cwd=cwd, env=env, capture_output=True, text=True)
    if r.returncode:
        raise RuntimeError(f"git {args[0]}: {r.stderr.strip()[-500:]}")
    return r.stdout


def basic_header(user, token):
    b64 = base64.b64encode(f"{user}:{token}".encode()).decode()
    print(f"::add-mask::{b64}")  # not covered by the secret masking
    return f"AUTHORIZATION: basic {b64}"


class Mirror:
    def __init__(self, args):
        self.args = args
        gh_token = os.environ["GITHUB_TOKEN"]
        cb_token = os.environ["CODEBERG_TOKEN"]
        self.gh = Api(
            GITHUB_API,
            {
                "Authorization": f"Bearer {gh_token}",
                "Accept": "application/vnd.github+json",
                "X-GitHub-Api-Version": "2022-11-28",
            },
        )
        self.cb = Api(CODEBERG + "/api/v1", {"Authorization": f"token {cb_token}"})
        self.cb_user = self.cb.get("/user")["login"]
        self.git_env = {
            **os.environ,
            "GIT_TERMINAL_PROMPT": "0",
            "GIT_CONFIG_COUNT": "2",
            "GIT_CONFIG_KEY_0": "http.https://github.com/.extraheader",
            "GIT_CONFIG_VALUE_0": basic_header("x-access-token", gh_token),
            "GIT_CONFIG_KEY_1": f"http.{CODEBERG}/.extraheader",
            "GIT_CONFIG_VALUE_1": basic_header(self.cb_user, cb_token),
        }

    def repos(self):
        exclude = {x.strip() for x in os.environ.get("EXCLUDE", "").split(",") if x.strip()}
        private = os.environ.get("MIRROR_PRIVATE", "false") == "true"
        for repo in self.gh.pages(f"/orgs/{self.args.github_org}/repos", type="all", per_page=100):
            if self.args.repo and repo["name"] not in self.args.repo:
                continue
            if repo["name"] in exclude or (repo["private"] and not private):
                log(f"skip {repo['name']}")
                continue
            yield repo

    def run(self):
        failed = []
        names = []
        for repo in self.repos():
            names.append(repo["name"])
            log(f"::group::{repo['name']}")
            try:
                self.sync_repo(repo)
            except Exception as e:  # keep going; report at the end
                log(f"::error::{repo['name']}: {e}")
                failed.append(repo["name"])
            log("::endgroup::")
        if not self.args.repo:
            known = {r["name"] for r in self.cb.pages(f"/orgs/{self.args.codeberg_org}/repos", limit=50)}
            for name in sorted(known - set(names)):
                log(f"::warning::{name} exists on Codeberg but is not mirrored (not deleted)")
        if failed:
            sys.exit(f"failed: {', '.join(failed)}")

    def sync_repo(self, gh_repo):
        org, name = self.args.codeberg_org, gh_repo["name"]
        path = f"/repos/{org}/{name}"
        cb_repo = self.ensure_repo(gh_repo)
        if cb_repo.get("archived"):
            if gh_repo["archived"]:
                log("archived on both sides, skipped")
                return
            self.cb.call("PATCH", path, json={"archived": False})
        self.sync_git(gh_repo, cb_repo)
        self.sync_labels(gh_repo)
        self.sync_issues(gh_repo)
        self.sync_releases(gh_repo)
        if gh_repo["archived"]:
            self.cb.call("PATCH", path, json={"archived": True})

    def ensure_repo(self, gh_repo):
        org, name = self.args.codeberg_org, gh_repo["name"]
        description = f"[Mirror] {gh_repo.get('description') or name} - {gh_repo['html_url']}"
        r = self.cb.request("GET", f"/repos/{org}/{name}")
        if r.status_code == 404:
            r = self.cb.call(
                "POST",
                f"/orgs/{org}/repos",
                json={"name": name, "description": description, "private": gh_repo["private"]},
            )
        elif not r.ok:
            raise RuntimeError(f"GET repo: {r.status_code} {r.text[:300]}")
        cb_repo = r.json()
        cb_repo = self.cb.call(
            "PATCH",
            f"/repos/{org}/{name}",
            json={
                "description": description,
                "website": gh_repo.get("homepage") or "",
                "has_issues": True,
                "has_pull_requests": False,
                "has_projects": False,
                "has_wiki": False,
                "has_releases": True,
            },
        ).json()
        topics = gh_repo.get("topics") or []
        self.cb.request("PUT", f"/repos/{org}/{name}/topics", json={"topics": topics})
        return cb_repo

    def sync_git(self, gh_repo, cb_repo):
        org, name = self.args.codeberg_org, gh_repo["name"]
        src = f"https://github.com/{self.args.github_org}/{name}.git"
        dst = f"{CODEBERG}/{org}/{name}.git"
        specs = ["+refs/heads/*:refs/heads/*", "+refs/tags/*:refs/tags/*"]
        with tempfile.TemporaryDirectory() as tmp:
            git(["init", "--bare", "-q", "."], tmp, self.git_env)
            git(["fetch", "-q", "--no-tags", src, *specs], tmp, self.git_env)
            self.local_tags = set(
                git(["for-each-ref", "--format=%(refname:short)", "refs/tags"], tmp, self.git_env).split()
            )
            if not git(["for-each-ref", "--count=1", "refs/heads"], tmp, self.git_env):
                log("no branches, nothing to push")
                return
            git(["push", "-q", "--force", dst, *specs], tmp, self.git_env)
            default = gh_repo["default_branch"]
            if cb_repo.get("default_branch") != default:
                self.cb.call("PATCH", f"/repos/{org}/{name}", json={"default_branch": default})
            # pruning after the default branch switch: Forgejo refuses to delete the default branch
            git(["push", "-q", "--force", "--prune", dst, *specs], tmp, self.git_env)
        log("git synced")

    def sync_labels(self, gh_repo):
        org, name = self.args.codeberg_org, gh_repo["name"]
        base = f"/repos/{org}/{name}/labels"
        want = {l["name"]: (l["color"], l.get("description") or "") for l in
                self.gh.pages(f"/repos/{self.args.github_org}/{name}/labels", per_page=100)}
        for label, color in PR_LABELS.items():
            want.setdefault(label, (color, ""))
        have = {l["name"]: l for l in self.cb.pages(base, limit=50)}
        for label, (color, desc) in want.items():
            payload = {"name": label, "color": "#" + color, "description": desc}
            cur = have.get(label)
            if not cur:
                self.cb.call("POST", base, json=payload)
            elif cur["color"].lstrip("#").lower() != color.lower() or cur.get("description", "") != desc:
                self.cb.call("PATCH", f"{base}/{cur['id']}", json=payload)
        self.label_ids = {l["name"]: l["id"] for l in self.cb.pages(base, limit=50)}

    def sync_issues(self, gh_repo):
        org, name = self.args.codeberg_org, gh_repo["name"]
        ghr = f"/repos/{self.args.github_org}/{name}"
        base = f"/repos/{org}/{name}"
        pulls = {p["number"]: p for p in self.gh.pages(f"{ghr}/pulls", state="all", per_page=100)}
        items = list(self.gh.pages(f"{ghr}/issues", state="all", per_page=100, sort="created", direction="asc"))
        existing = {}
        for i in self.cb.pages(f"{base}/issues", state="all", type="issues", limit=50):
            key, rev = parse_marker(i["body"])
            if key:
                existing[key] = (i["number"], rev)

        index = {}
        seen = set()
        created = updated = 0
        for item in items:
            key = f"issue:{item['number']}"
            seen.add(key)
            pr = pulls.get(item["number"]) if "pull_request" in item else None
            labels = [l["name"] for l in item["labels"]]
            if "pull_request" in item:
                labels.append("pull-request")
                if pr and pr.get("merged_at"):
                    labels.append("merged")
            ids = [self.label_ids[l] for l in labels if l in self.label_ids]
            rev = item["updated_at"]
            cur = existing.get(key)
            if cur and cur[1] == rev:
                index[item["number"]] = cur[0]
                continue
            body = self.issue_body(gh_repo, item, pr, key, rev)
            state = item["state"]
            if cur:
                self.cb.call("PATCH", f"{base}/issues/{cur[0]}",
                             json={"title": item["title"], "body": body, "state": state})
                self.cb.call("PUT", f"{base}/issues/{cur[0]}/labels", json={"labels": ids})
                index[item["number"]] = cur[0]
                updated += 1
            else:
                n = self.cb.call("POST", f"{base}/issues",
                                 json={"title": item["title"], "body": body, "labels": ids}).json()["number"]
                if state == "closed":
                    self.cb.call("PATCH", f"{base}/issues/{n}", json={"state": "closed"})
                index[item["number"]] = n
                created += 1

        removed = 0
        for key, (n, _) in existing.items():
            if key not in seen:
                self.cb.call("DELETE", f"{base}/issues/{n}")
                removed += 1
        log(f"issues/PRs: {created} created, {updated} updated, {removed} removed")
        self.sync_comments(gh_repo, index)

    def issue_body(self, gh_repo, item, pr, key, rev):
        kind = "Pull request" if pr or "pull_request" in item else "Issue"
        url = item["html_url"]
        ref = f"{self.args.github_org}/{gh_repo['name']}#{item['number']}"
        head = (
            f"> **Mirrored from [{ref}]({url})**. {kind} opened by {user_link(item['user'])} "
            f"on {item['created_at'][:10]}."
        )
        if pr:
            status = "merged" if pr.get("merged_at") else pr["state"]
            if pr.get("draft"):
                status += ", draft"
            head += f"\n> Status: {status}. `{pr['head']['label']}` into `{pr['base']['ref']}`."
        head += "\n> Read-only mirror: discussion happens on GitHub."
        return f"{head}\n\n{mention_safe(item.get('body'))}\n\n{marker(key, rev)}"

    def sync_comments(self, gh_repo, index):
        org, name = self.args.codeberg_org, gh_repo["name"]
        base = f"/repos/{org}/{name}"
        existing = {}
        for c in self.cb.pages(f"{base}/issues/comments", limit=50):
            key, rev = parse_marker(c["body"])
            if key:
                existing[key] = (c["id"], rev)
        seen = set()
        created = updated = 0
        gh_comments = self.gh.pages(
            f"/repos/{self.args.github_org}/{name}/issues/comments", per_page=100
        )
        for c in gh_comments:
            number = int(c["issue_url"].rsplit("/", 1)[1])
            if number not in index:
                continue
            key = f"comment:{c['id']}"
            seen.add(key)
            cur = existing.get(key)
            if cur and cur[1] == c["updated_at"]:
                continue
            body = (
                f"> {user_link(c['user'])} [commented]({c['html_url']}) on {c['created_at'][:10]}:\n\n"
                f"{mention_safe(c['body'])}\n\n{marker(key, c['updated_at'])}"
            )
            if cur:
                self.cb.call("PATCH", f"{base}/issues/comments/{cur[0]}", json={"body": body})
                updated += 1
            else:
                self.cb.call("POST", f"{base}/issues/{index[number]}/comments", json={"body": body})
                created += 1
        removed = 0
        for key, (cid, _) in existing.items():
            if key not in seen:
                self.cb.request("DELETE", f"{base}/issues/comments/{cid}")
                removed += 1
        log(f"comments: {created} created, {updated} updated, {removed} removed")

    def sync_releases(self, gh_repo):
        org, name = self.args.codeberg_org, gh_repo["name"]
        base = f"/repos/{org}/{name}/releases"
        gh_releases = [
            r for r in self.gh.pages(f"/repos/{self.args.github_org}/{name}/releases", per_page=100)
            if not r["draft"] and r["tag_name"] in self.local_tags
        ]
        have = {r["tag_name"]: r for r in self.cb.pages(base, limit=50)}
        for rel in gh_releases:
            payload = {
                "tag_name": rel["tag_name"],
                "name": rel["name"] or rel["tag_name"],
                "body": mention_safe(rel["body"]),
                "prerelease": rel["prerelease"],
                "draft": False,
            }
            cur = have.get(rel["tag_name"])
            if not cur:
                cur = self.cb.call("POST", base, json=payload).json()
            elif any(cur.get(k) != v for k, v in payload.items()):
                cur = self.cb.call("PATCH", f"{base}/{cur['id']}", json=payload).json()
            self.sync_assets(base, rel, cur)
        wanted = {r["tag_name"] for r in gh_releases}
        removed = 0
        for tag, cur in have.items():
            if tag not in wanted:
                self.cb.call("DELETE", f"{base}/{cur['id']}")
                removed += 1
        log(f"releases: {len(gh_releases)} synced, {removed} removed")

    def sync_assets(self, base, rel, cur):
        have = {a["name"]: a for a in cur.get("assets") or []}
        want = {a["name"]: a for a in rel["assets"] if a["state"] == "uploaded"}
        for asset_name, a in have.items():
            if asset_name not in want or want[asset_name]["size"] != a["size"]:
                self.cb.call("DELETE", f"{base}/{cur['id']}/assets/{a['id']}")
        for asset_name, a in want.items():
            if asset_name in have and have[asset_name]["size"] == a["size"]:
                continue
            with tempfile.TemporaryFile() as f:
                with self.gh.call("GET", a["url"], headers={"Accept": "application/octet-stream"}, stream=True) as r:
                    for chunk in r.iter_content(1 << 20):
                        f.write(chunk)
                f.seek(0)
                self.cb.call("POST", f"{base}/{cur['id']}/assets", params={"name": asset_name},
                             files={"attachment": (asset_name, f)})


def main():
    p = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    p.add_argument("--github-org", required=True)
    p.add_argument("--codeberg-org", required=True)
    p.add_argument("--repo", action="append", help="only this repository (repeatable)")
    Mirror(p.parse_args()).run()


if __name__ == "__main__":
    main()
