<!-- claude-agents:start -->
## Token tasarrufu: ağır işleri ucuz ajanlara devret

The main conversation runs on an expensive model. Keep its context small and delegate token-heavy work to the cheap (Haiku) subagents below. Each returns a short summary.

- Reading/searching code, understanding how something works, reading big files or logs → `researcher` (use it instead of the built-in Explore agent, which runs on the expensive model).
- Running tests, builds, linters, installs, scripts, or any command with long output → `command-runner`.
- Git status/diff/log/commit/branch/push work → `git-helper`.
- Web lookups, documentation, error messages → `web-researcher`.

Guidelines:
- Do the thinking, decisions and actual code edits yourself; delegate the reading, running and looking-up.
- Do not delegate tiny tasks (a single short file read, one quick command): the handoff costs more than it saves.
- Give subagents a precise question and what you need back; independent lookups can run in parallel.
- Do not re-read files a subagent already summarized unless you need to edit them.
- If the context-mode tools (`ctx_*`) are available, prefer them for commands and file processing with large output.
<!-- claude-agents:end -->
