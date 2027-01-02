---
name: fleet-runtime-dev
description: Develop and review fleet-runtime public package APIs, compatibility, documentation, and consumer contracts. Use for any change to @jlapenna/fleet-runtime, such as env parsing, structured logging, shared Vitest shims or package exports.
---

# fleet-runtime-dev

Read [ARCHITECTURE.md](../../../ARCHITECTURE.md) and the
[documentation index](../../../docs/README.md). Work in a dedicated feature
worktree from fresh `origin/main`. Install with `pnpm install --frozen-lockfile`.

## Locate the contract

`src/env.ts` owns environment normalization; `src/logging.ts` owns structured
logging; `src/vitest/` owns optional test helpers. `package.json` exports and
`tsconfig.build.json` own the published import and declaration boundary.
Author source, never `dist/` by hand, and commit the `dist/` that `pnpm test`
rebuilds in the same change: consumers install this package from Git, so they
run the committed `dist/`. CI fails when it is stale. Inspect the
matching `test/*.test.mjs` consumer contract before changing a public subpath.
Application environment names, dispatch identity, business policy, and rollout
remain with consumers. Add a shared primitive only when its contract is useful
across consumers without importing their policy.

## Verify and deliver

Run the focused contract during iteration and `pnpm test` before delivery.
This builds the package and exercises its consumer contracts. It does not
prove a consumer has installed or deployed the new artifact. For an integration
change, identify the consuming import and the additional proof needed there.
Commit and push normally, require current-head CI and review, and follow the
shared PR delivery workflow through protected merge and safe worktree cleanup.

To improve agent guidance, use
[repo-tools:harness-maintenance](https://github.com/jlapenna/repo-tools/blob/main/plugins/repo-tools/skills/harness-maintenance/SKILL.md).
