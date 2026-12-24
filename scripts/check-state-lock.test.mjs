import assert from "node:assert/strict";
import { spawnSync } from "node:child_process";
import { mkdtempSync, readFileSync, rmSync, writeFileSync } from "node:fs";
import { tmpdir } from "node:os";
import { join } from "node:path";
import { test } from "node:test";

for (const mode of ["locked", "ignored", "unavailable"]) {
  test(`backend probe handles ${mode} conditional writes and removes only its probe object`, () => {
    const directory = mkdtempSync(join(tmpdir(), "github-iac-test-"));
    try {
      writeFileSync(join(directory, "aws"), `#!/bin/sh
echo "$2" >> "$PROBE_LOG"
if [ "$2" = delete-object ]; then exit 0; fi
if [ ! -f "$PROBE_MARKER" ]; then touch "$PROBE_MARKER"; exit 0; fi
case "$PROBE_MODE" in
  locked) echo "PreconditionFailed (412)" >&2; exit 1 ;;
  ignored) exit 0 ;;
  unavailable) echo "ServiceUnavailable (503), request id: 412" >&2; exit 1 ;;
esac
`, { mode: 0o700 });
      const result = spawnSync("bash", [new URL("./check-state-lock.sh", import.meta.url).pathname], {
        encoding: "utf8",
        env: {
          ...process.env,
          PATH: `${directory}:${process.env.PATH}`,
          PROBE_LOG: join(directory, "calls"),
          PROBE_MARKER: join(directory, "marker"),
          PROBE_MODE: mode,
          OPENTOFU_BUCKET: "test-bucket",
          AWS_ENDPOINT_URL_S3: "https://example.invalid",
          AWS_REGION: "example",
          GITHUB_RUN_ID: "1",
          GITHUB_RUN_ATTEMPT: "1",
        },
      });
      assert.equal(result.status, mode === "locked" ? 0 : 1, result.stderr);
      assert.deepEqual(readFileSync(join(directory, "calls"), "utf8").trim().split("\n"), [
        "put-object", "put-object", "delete-object",
      ]);
    } finally {
      rmSync(directory, { recursive: true });
    }
  });
}
