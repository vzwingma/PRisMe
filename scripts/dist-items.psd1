# Contenu des branches de distribution générées (AP 008, ADR 007).
# Chemins relatifs à la racine du dépôt ; les dossiers sont copiés récursivement (exclusions .copilotignore appliquées).
# Optional = $true : élément absent ignoré. Exclude : motifs de noms de fichiers exclus partout.
@{
    claude = @{
        Branch   = 'dist/claude'
        Manifest = '.claude-plugin/plugin.json'   # reçoit la version de la release
        Exclude  = @('SKILL.copilot.md')
        Items    = @(
            @{ Path = '.claude-plugin/plugin.json' }
            @{ Path = '.claude/agents' }
            @{ Path = '.claude/skills' }
            @{ Path = '.claude/hooks' }
            @{ Path = '.claude/settings.template.json' }
            @{ Path = '.claude/CLAUDE.template.md' }
            @{ Path = '.claude/CHANGELOG.md' }
            @{ Path = '.claude/PLANS.md' }
            @{ Path = '.claude/README.md' }
            @{ Path = 'docs/ARCHITECTURE.template.md' }
            @{ Path = 'docs/adr/ADR-TEMPLATE.md' }
            @{ Path = 'docs/diagrams'; Optional = $true }
            @{ Path = 'README.md' }
            @{ Path = 'PLUGIN.md' }
            @{ Path = 'QUICK_START_CLAUDE.md' }
            @{ Path = 'LICENSE'; Optional = $true }
        )
    }
}
