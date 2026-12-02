# Agent instructions for medical-triage-agent

This repository builds a 4-week CHSA proof of concept for a bilingual medical triage
assistant. The assistant supports clinical staff during initial emergency triage; it is not
an autonomous diagnosis or treatment system.

## Working rules

- Read the real flow before changing code.
- Reuse existing tools, patterns, and helpers before creating new ones.
- Keep diffs small and centered on the request.
- Add a runnable test for any non-trivial logic.
- Use `docs/agents/readme-agent.md` when changing `README.md`.
- Use `docs/agents/presentation-agent.md` when changing presentation material.
- Follow source intake rules in `docs/source-policy.md`.
- Follow medical safety limits in `docs/medical-safety.md`.
- Follow privacy and RGPD rules in `docs/privacy-rgpd.md`.
- Document structural decisions in `docs/decisions/`.

### Git / commits

Before creating any Git commit:

1. Read and follow `docs/git-workflow.md`.
2. Treat the rules in that file as mandatory.
3. Do not commit until all required checks described there have passed.
4. Generate the commit message according to the conventions in that file.

## Expected commands

```bash
uv sync
make check
```

`make check` is the single local and CI quality gate.

## Git commits

Whenever the user asks to commit:

1. Before running any Git commit command, read `docs/git-workflow.md` in full.
2. Follow all instructions in that file.
3. Before committing, explicitly say:
   `Git workflow guidelines loaded.`
4. If `docs/git-workflow.md` cannot be read, do not commit.
5. Do not silently skip any required check. If a required check cannot run or fails,
   report it and follow the failure policy defined in `docs/git-workflow.md`.