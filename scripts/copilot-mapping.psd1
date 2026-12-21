@{
    # Mapping Claude Code -> GitHub Copilot used by sync-claude-to-github.ps1 (ADR 003).
    # Generated Copilot frontmatter = name + description (from .claude/) + fields below.
    # Values are raw YAML, written as-is.

    # Claude model alias -> Copilot model (AP 006, decision D1: agent models follow the source alias,
    # no per-agent override). Format = qualified display name '<name> (copilot)', as shown in the Copilot Chat
    # model picker (VS Code custom agents, "Local" format '<model name> (<vendor>)').
    # 2026-12-21: replaces the CLI catalog identifier ('claude-opus-5.5'), rejected by VS Code with
    # "400 The requested model is not supported". Probe 2026-10-15 (Copilot CLI 1.0.99-0): the CLI accepts the
    # display name too; an unknown value only prints a warning and falls back to the default model
    # (silent-substitution risk: see AP 006 T3.2). The '(copilot)' suffix is not re-probed on the CLI.
    # Alias without entry -> no 'model' field (Copilot default model).
    ModelMap = @{
        opus   = 'Claude Opus 5.5 (copilot)'
        sonnet = 'Claude Sonnet 5.5 (copilot)'
        # AP 010 (DOCly): Claude Haiku 5.5 (user choice, Gate #2 2026-12-18).
        haiku  = 'Claude Haiku 5.5 (copilot)'
    }

    # Claude tool -> Copilot CLI tool alias (AP 006, ARCos projection strategy #1).
    # 'tools' is derived from the Claude agent frontmatter (least privilege). MAINa, DEVon and QALvin have no Claude
    # 'tools' field (they inherit the project's MCP servers): their Copilot 'tools' is fixed in Agents below.
    # Claude names that are neither mapped here nor listed in DroppedTools raise a visible warning in the
    # generator output and are NOT emitted.
    ToolMap = @{
        Read       = 'read'
        Grep       = 'search'
        Glob       = 'search'
        WebFetch   = 'web'
        WebSearch  = 'web'
        Edit       = 'edit'
        Write      = 'edit'
        Bash       = 'execute'
        TodoWrite  = 'todo'
        TaskCreate = 'todo'
        TaskUpdate = 'todo'
        TaskList   = 'todo'
        TaskGet    = 'todo'
        Agent      = 'agent'
    }

    # Claude tools deliberately without Copilot CLI equivalent (name -> reason). Still reported by the
    # generator, never silently added. The presence of this key enables strict tool derivation.
    DroppedTools = @{
        AskUserQuestion = 'Claude-only; gates are asked explicitly in text (copilot-only blocks)'
        SendMessage     = 'Claude-only; no equivalent verified for Copilot CLI'
        Skill           = 'no verified tool alias; skills are loaded through the explicit loading notice of the profile'
    }

    # Per-agent Copilot-only fields (override anything derived from .claude/). Keys other than model, tools
    # and skills are emitted as-is after 'model'.
    # MAINa: 'agents' is NOT a Copilot CLI field (ignored with a warning, CLI 1.0.128): not emitted.
    # 'disable-model-invocation: true' = main session agent only (copilot --agent MAINa / /agent MAINa),
    # never delegated as a sub-agent (its human gates need a direct exchange with the developer).
    Agents = @{
        MAINa = @{
            'disable-model-invocation' = 'true'
            tools = '[agent, read, search, edit, execute, todo]'
        }
        DEVon = @{
            tools = '[read, edit, execute, search, todo]'
        }
        QALvin = @{
            tools = '[read, edit, execute, search, todo]'
        }
    }
}
