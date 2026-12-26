import { expect, test } from "bun:test";
import { existsSync } from "node:fs";
import { resolve } from "node:path";
import config from "../.coderabbit.config";

const repoRoot = resolve(import.meta.dir, "..");

test("CodeRabbit の profile は assertive", () => {
  expect(config.reviews?.profile).toBe("assertive");
});

// YAML があると CodeRabbit は .coderabbit.config.ts を読まない (マージもしない)。
test.each([".coderabbit.yaml", ".coderabbit.yml"])("ルートに %s を置かない", (name) => {
  expect(existsSync(resolve(repoRoot, name))).toBe(false);
});
