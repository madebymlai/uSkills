import { describe, it } from "node:test";
import assert from "node:assert/strict";
import { existsSync, readdirSync, readFileSync } from "node:fs";
import { join, resolve } from "node:path";
import { fileURLToPath } from "node:url";

const ROOT = resolve(fileURLToPath(new URL("..", import.meta.url)));

function readJson(relPath) {
  return JSON.parse(readFileSync(join(ROOT, relPath), "utf8"));
}

function listMarkdown(relDir) {
  return readdirSync(join(ROOT, relDir))
    .filter((name) => name.endsWith(".md"))
    .sort();
}

describe("uSkills plugin manifests and agent parity", () => {
  it("keeps identical Markdown bodies across Antigravity, Claude, and Pi agents", () => {
    const dirs = {
      antigravity: "agents",
      claude: "agents-claude",
      pi: "agents-pi",
    };
    const expected = listMarkdown(dirs.antigravity);
    assert.ok(expected.length > 0, "expected at least one agent definition");

    for (const [harness, dir] of Object.entries(dirs)) {
      assert.deepEqual(listMarkdown(dir), expected, `${harness} agent list mismatch`);
    }

    for (const file of expected) {
      const bodies = {};
      for (const [harness, dir] of Object.entries(dirs)) {
        const text = readFileSync(join(ROOT, dir, file), "utf8");
        const parts = text.split("---\n");
        assert.ok(parts.length >= 3 && parts[0] === "", `${harness}/${file} missing YAML frontmatter`);
        bodies[harness] = parts.slice(2).join("---\n");
      }
      assert.equal(bodies.claude, bodies.antigravity, `claude/${file} body diverged`);
      assert.equal(bodies.pi, bodies.antigravity, `pi/${file} body diverged`);
    }
  });

  it("wires every Claude agent into .claude-plugin/plugin.json and omits version for git-SHA tracking", () => {
    const manifest = readJson(".claude-plugin/plugin.json");
    const marketplace = readJson(".claude-plugin/marketplace.json");

    assert.equal(manifest.name, "uskills");
    assert.equal(manifest.version, undefined, "omit version so Claude tracks git commit SHA");
    const expectedPaths = listMarkdown("agents-claude").map((f) => `./agents-claude/${f}`);
    assert.deepEqual([...manifest.agents].sort(), expectedPaths);
    assert.equal(marketplace.plugins[0].name, "uskills");
    assert.equal(marketplace.plugins[0].source, "./");
  });

  it("keeps package.json dependency-free and lockfile-free for multi-harness compatibility", () => {
    const pkg = readJson("package.json");
    assert.equal(pkg.name, "uskills");
    assert.equal(pkg.dependencies, undefined, "no runtime dependencies at shared plugin root");
    assert.deepEqual(pkg.pi.skills, ["./skills"]);
    assert.deepEqual(pkg.pi.subagents.agents, ["./agents-pi"]);
    for (const lockfile of ["package-lock.json", "bun.lock", "bun.lockb", "pnpm-lock.yaml"]) {
      assert.equal(existsSync(join(ROOT, lockfile)), false, `unexpected root lockfile: ${lockfile}`);
    }
  });

  it("declares a valid kebab-case name in .antigravity-plugin/plugin.json", () => {
    const manifest = readJson(".antigravity-plugin/plugin.json");
    assert.match(manifest.name, /^[a-z0-9]+(-[a-z0-9]+)*$/);
    assert.equal(manifest.name, "uskills");
  });

  it("keeps Pi subagent frontmatter invariants (auto-exit, codemode, no spawning tools)", () => {
    for (const file of listMarkdown("agents-pi")) {
      const text = readFileSync(join(ROOT, "agents-pi", file), "utf8");
      const frontmatter = text.split("---\n")[1] ?? "";
      assert.match(frontmatter, /^auto-exit:\s*true$/m, `agents-pi/${file} must set auto-exit: true`);
      const toolsLine = frontmatter.match(/^tools:\s*(.+)$/m)?.[1] ?? "";
      const tools = toolsLine.split(",").map((t) => t.trim());
      assert.ok(tools.includes("codemode"), `agents-pi/${file} must include codemode`);
      for (const forbidden of ["subagent", "subagents_list"]) {
        assert.ok(!tools.includes(forbidden), `agents-pi/${file} must not grant ${forbidden}`);
      }
    }
  });
});
