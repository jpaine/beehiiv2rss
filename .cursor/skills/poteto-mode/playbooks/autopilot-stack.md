### Autopilot-stack

**You own the stack, never the landing. Hand the operator one linear stack of base-chained draft PRs to review and land.**

1. **Spawn one owner per PR in the queue.** Resolve the forge once for the program. GitHub CLI (`gh`) is the default. If `command -v origin` succeeds and Origin can resolve the repository, use `origin pr` for every PR operation. Otherwise stay on `gh` and record the fallback. Never require Graphite (`gt`). Each owner builds, opens its PR per `playbooks/opening-a-pr.md`, proves the change on the real artifact, and babysits to green per `playbooks/babysit.md`. Owners report **STACK-READY**, not merge-ready. They never merge, mark ready, retarget without the root, or arm auto-merge. The human (Jeffrey) owns landing.
2. **Give the topology one writer.** Owners push only their own branches and report each tip and its intended parent. Only you rebase or retarget a link. Append each clean PR in dependency order, with its base set to its parent's branch (`origin pr edit <pr> --base <parent-branch>` or `gh pr edit <pr> --base <parent-branch>`). Never require `gt`. An owner takes your push as its new base and lease, and on a conflict resolves its own slice for you to push.
3. **Absorb drift at the root.** Until the operator lands, rebase the chain bottom-up when trunk or a parent moved. Each new head needs its own green CI before you report STACK-READY.
4. **Deliver the chain, then keep your hands off it.** Each link carries its verdict in its PR. After the operator starts landing, nobody writes to the chain except coordinated retargets the operator requests. A mid-landing problem goes through you to the operator, and any fix waits for the operator's go.

**Reply:** catch the operator up per the **ketchup** skill, with links to the stack root and tip, a one-line verdict per link, and anything parked or excluded with the reason.
