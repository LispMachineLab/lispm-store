Connects Agent Client Protocol (ACP) coding agents to LispM Desktop and LispM Agent, with a native
Mac OS 9 Platinum chat interface built on `lispm-ui`.

## What it does

- Automatically registers built-in ACP harness presets (`codex-acp`, `claude-acp`, `gemini-acp`,
  `opencode-acp`, `copilot-acp`, `goose-acp`, `qwen-acp`, and `cursor-acp`). Each agent stays
  hidden until its executable is found on `PATH`.
- Runs ACP sessions inside the editor's workspace alongside LispM Agent, Claude Code, and Codex,
  listing live status (`working`, `idle`, `blocked`) in the Agents sidebar and persisting session
  metadata across restarts.
- Renders conversations with `lispm-ui` Platinum controls: collapsible Thinking and Tool cards,
  inline Permission dialogs with clickable `Allow once` / `Reject` push buttons, and a Codex-style
  bottom control bar for switching `Model` and `Mode`.
- Serves each session a scoped local HTTP MCP server, directory-bounded `fs/*` callbacks, and
  directory-bounded `terminal/*` execution, with full `lispm-agents-bridge` multi-agent peer
  support and `lispm-job` cancellation.

## Using it

Install any ACP-compatible CLI (such as `gemini`, `opencode`, `codex-acp`, `claude-agent-acp`,
`copilot`, `goose`, `qwen`, or `cursor-agent`) so it is on `PATH`. Its sessions then appear in the
Agents sidebar and under `C-c a s`.

You can also register custom ACP harnesses in your configuration with `lispm-acp-agents-define`.

Removing the extension in the App Store unregisters all ACP agents immediately; saved session
metadata remains in `~/.emacs.d/lispm-acp-sessions.eld`.

## Where it comes from

`lispm-acp` is maintained by LispMachineLab under the AGPL-3.0-or-later license at
[github.com/LispMachineLab/lispm-acp](https://github.com/LispMachineLab/lispm-acp).
