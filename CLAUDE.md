Skills are organized into bucket folders under `skills/`:

- `maturity/`: evidence-first maintenance routines (the promoted set)

Every skill in a promoted bucket must have a reference in the top-level
`README.md` and an entry in `.claude-plugin/plugin.json`'s `skills` array (the
plugin ships exactly the promoted set). Run `claude plugin validate . --strict`
after touching either manifest. `.claude-plugin/marketplace.json` makes the
repo its own single-plugin marketplace; for this repo that is the documented
install route (see "The canonical install block" below).

Each bucket folder has a `README.md` listing every skill in the bucket with a
one-line description, the skill name linked to its `SKILL.md`, grouped into
**User-invoked** and **Model-invoked**.

Each promoted skill also has a human-facing docs page at
`docs/<bucket>/<skill-name>.md` carrying four sections: **What it does**,
**When to reach for it**, **Common questions**, and **It's working if**. When
you add, rename, or change the behaviour of a promoted skill, re-sync its docs
page.

Every `SKILL.md` is either:

- **User-invoked**: `disable-model-invocation: true` in the frontmatter.
  Reachable only when the human types it.
- **Model-invoked**: no such flag. The frontmatter `description` must carry
  rich trigger phrasing (the situations and words that should make an agent
  reach for it), because that description is all the model sees when deciding.

All maturity routines are model-invoked: they are audit tools an agent
should reach for when the user describes the problem, not ceremonies the user
must know by name.

Versioning is changesets-driven: add a changeset with every user-visible skill
change; `npm run version` keeps `.claude-plugin/plugin.json` in lockstep with
`package.json` via `scripts/sync-plugin-version.mjs`.

To (re)link every skill into `~/.claude/skills`, run
`scripts/link-skills.sh` (maintainer-only, unsupported); re-run after adding,
removing, or renaming a skill.

## The canonical install block

One install story, one wording. `README.md` and every page under `docs/` must
say this and nothing else. Change it here first, then propagate.

This repo is its own single-plugin marketplace via
`.claude-plugin/marketplace.json`. It is not listed in Claude Code's official
marketplace; the marketplace-add step is therefore part of the documented
route, not a fallback.

Claude Code, the plugin:

```
/plugin marketplace add ANcpLua/maturity-skills
/plugin install maturity-skills@ancplua
```

Other agents: copy the skill folders you want from `skills/maturity/` into
the harness's skill directory. The two routes are exclusive: the plugin is a
managed bundle you subscribe to, copied files are yours to edit, and
installing both leaves every skill twice.
