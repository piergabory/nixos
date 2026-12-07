# Temporary workarounds

- **OpenCode 2 / Stylix theme target** — Stylix currently configures its OpenCode
  theme through `programs.opencode.tui`, which OpenCode 2 ignores. The shared
  OpenCode profile clears `tui` and selects the generated Stylix theme through
  `programs.opencode.cli.theme`. Remove this override once the Stylix target
  configures the OpenCode 2 `cli` option directly.
