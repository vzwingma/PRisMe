@{
    # Mapping Claude Code -> GitHub Copilot used by sync-claude-to-github.ps1 (ADR 003).
    # Generated Copilot frontmatter = name + description (from .claude/) + fields below.
    # Values are raw YAML, written as-is.

    # Claude model alias -> Copilot model (AP 006, decision D1: agent models follow the source alias,
    # no per-agent override). Value = raw YAML ordered list, tried in order (user choice 2026-12-21):
    #   1. qualified picker name '<name> (copilot)' (VS Code; a CLI catalog id there -> "400 The requested model
    #      is not supported");
    #   2. Copilot CLI catalog id ('/model <id>'; the CLI does not resolve the '(copilot)' name);
    #   3. 'auto' (Copilot picks), last resort. Without a valid entry, Copilot CLI prints "None of the agent's
    #      preferred models are available" and keeps the current model.
    # Alias without entry -> no 'model' field (Copilot default model).
    ModelMap = @{
        opus   = "['Claude Opus 5.5 (copilot)', claude-opus-5.5, auto]"
        sonnet = "['Claude Sonnet 5.5 (copilot)', claude-sonnet-5.5, auto]"
        # AP 010 (DOCly): Claude Haiku 5.5 (user choice, Gate #2 2026-12-18).
        haiku  = "['Claude Haiku 5.5 (copilot)', claude-haiku-5.5, auto]"
    }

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
