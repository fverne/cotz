# COTZ coding rules

Draft for review. Follow explicit user instructions first. Official Helix documentation takes
precedence over GLua style. Check the bundled `gamemodes/helix/` for compatibility and use the
installed API when it differs from the docs. [Helix documentation](https://docs.gethelix.co/)

Read the project and affected feature documentation before editing. Inspect callers and loaders
before changing shared behavior. [README](README.md) · [Repository layout](docs/repository-layout.md)

## Skills

Use the relevant installed skills from the companion `cotz_assets/skills/` directory.

| Work | Skill |
| --- | --- |
| COTZ schema and plugin code, items and bases, gameplay, UI/HUD, balance, and verification | `cotz-helix` |
| Writing, reviewing, or refactoring Lua | `glua-style`, with COTZ overrides in `cotz-helix` |
| Town NPC dialogue and contact profiles | `cotz-dialogue` |
| Models, textures, sounds, animations, and Workshop asset work | `cotz-assets` |

For COTZ prose, read the writing guide, relevant examples, and owning definitions. For dialogue,
also read the existing contact profile.
[Writing guide](docs/writing-guide.md) · [Reference examples](docs/writing-references/README.md) ·
[Contact profiles](docs/npc-overhaul/contacts/README.md)

When implementing a mutant, complete its harvest items and poaching registration.
[New mutant checklist](docs/mutant-base.md#new-mutant-checklist)

## Working in this checkout

- Keep changes focused and preserve unrelated local work. Prefer COTZ extension points and keep
  `archive/` inactive. Commit, push, or publish only when requested.
- Use `tests/run.sh` for repository tests and follow the verification reference in `cotz-helix`
  to select checks. Verify runtime behavior in multiplayer when applicable. Follow the offline
  workflow in `cotz-assets` for asset validation.
- Keep script output brief in agent sessions. Use the test runner's summary and read targeted
  excerpts in `outputs/test-logs/` as needed. For other scripts, capture detailed output to a log
  and surface progress, exit status, and a short failure excerpt. Preserve stdout used as data.
- Update nearby documentation when behavior, configuration, loading, or balance policy changes.
  Review the diff for unrelated edits, whitespace errors, and accidental secrets. Report the
  checks actually run and any material limits.
