# pstack (vendored)

This directory contains a vendored copy of **pstack** from Lauren Tan's [poteto](https://github.com/cursor/plugins/tree/main/pstack) plugin in the [cursor/plugins](https://github.com/cursor/plugins) repository.

- **License:** MIT (see [LICENSE](./LICENSE))
- **Source:** https://github.com/cursor/plugins/tree/main/pstack
- **Upstream commit:** `190d28736eff128ec94f502a22c7fe0c4b56cd37`

This fork pins models for this repo and tightens agent PR safety; see `.cursor/rules/` and [principles-index.md](./principles-index.md).

## Jeffrey opt-in only (not auto-routed)

These upstream artifacts are vendored for explicit use but are **never** auto-selected by `poteto-mode`, [principles-index.md](./principles-index.md), or other routers:

- [shipping](./poteto-mode/playbooks/shipping.md)
- [autonomous-run](./poteto-mode/playbooks/autonomous-run.md)
- [autopilot-full](./poteto-mode/playbooks/autopilot-full.md)
- [principle-never-block-on-the-human](./principle-never-block-on-the-human/SKILL.md)

Each file states that it runs only when Jeffrey invokes it by name in a task. PR handling follows `.cursor/rules/agent-pr-and-safety.mdc`: every PR opens as a draft, agents never mark a PR ready and never merge, named invocation does not change that, and Jeffrey merges.
