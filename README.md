# 🌈 PRisMe — harnais multi-agents à gates humains

> Une équipe d'agents IA, où **l'humain garde la main**.

<img width="1672" height="533" alt="image" src="https://github.com/user-attachments/assets/9149a63a-27cd-4a02-a767-d581475b0b4e" />

---

## 🔺 PRisMe en bref

### Pourquoi ce nom

- **Prisme** : une demande entre, et elle est décomposée en couleurs, une par agent (⚫ MAINa, 🟠 ARCos,
  🔵 DEVon, 🟢 QALvin, 🟣 DOCly, 🟡 UXia, 🔴 VIGIe, 🟤 MÉTis). L'équipe peut grandir sans changer de nom : chaque
  nouvel agent ajoute une couleur.
- **PR is Me** : la pull request, c'est moi. Aucun agent n'avance sans décision explicite du 👤 Développeur humain
  à chaque gate.

### L'équipe

| Agent | Rôle | Écrit |
|---|---|---|
| ⚫ **MAINa** | Orchestratrice : cadre la demande, consulte ARCos, crée le Plan d'Action, délègue et tient les gates | Plan d'Action, journal des gates |
| 🟠 **ARCos** | Architecture : compare au moins 2 options, recommande, prépare l'ADR | rien (lecture seule) |
| 🔵 **DEVon** | Implémentation de la phase validée, par le plus petit changement complet | code de production |
| 🟢 **QALvin** | Tests : nominal, erreurs, cas limites, couverture | tests |
| 🟣 **DOCly** | Documentation : README, `docs/`, ADR | documentation |
| 🟡 **UXia** | Expérience utilisateur, si un écran change : parcours au cadrage, revue dans l'application lancée | rien (revue) |
| 🔴 **VIGIe** | Sécurité et confidentialité, si accès, données privées, secrets ou tiers sont touchés : revue du diff | rien (revue) |
| 🟤 **MÉTis** | Règles métier, si une règle documentée est touchée : exemples chiffrés, vérification des tests | rien (revue) |

Chaque agent est cantonné à son périmètre par le garde-fou (`.claude/hooks/guard.sh` + `role-boundaries.conf`).

### Le workflow à gates

```
👤 besoin → ⚫ MAINa + 🟠 ARCos (options)  → Gate #0 choix de solution
          → ⚫ MAINa (Plan d'Action, ADR)  → Gate #1 validation du plan
            [bug : 🟢 QALvin écrit d'abord le test qui le reproduit]
          → 🔵 DEVon (code + revue auto)    → [🟡 UXia, 🔴 VIGIe] → Gate #2 validation du code
          → 🟢 QALvin (tests)               → [🟤 MÉTis]          → Gate #3 validation des tests
          → 🟣 DOCly (docs, ADR acceptée)   → Gate #4 clôture
```

À chaque gate, MAINa présente le livrable et ses preuves, puis demande **GO / AJUSTER / STOP**. Aucun gate n'est
sauté ni présumé (skill `gate-protocol`). UXia, VIGIe et MÉTis ne sont consultées que si leur sujet est touché ;
alors leur revue n'est jamais sautée (ADR 009).

### Ce que fournit le plugin `prisme`

- les 8 agents : `prisme:MAINa`, `prisme:ARCos`, `prisme:DEVon`, `prisme:QALvin`, `prisme:DOCly`, `prisme:UXia`, `prisme:VIGIe`, `prisme:METis` ;
- les commandes : `/prisme:maina`, `/prisme:arcos`, `/prisme:devon`, `/prisme:qalvin`, `/prisme:docly`,
  `/prisme:uxia`, `/prisme:vigie`, `/prisme:metis`, `/prisme:maina-help`, `/prisme:init-harness`,
  `/prisme:update-harness` ;
- les procédures préchargées par les agents : `plan-creation`, `plan-phase-execution`, `gate-protocol`,
  `parallel-guide`, `adr-writing`, `principes-codage`, `format-externe`, `versions-et-nouveautes` ;
- les guides optionnels `ergonomie`, `performance`, `contrats-api` et `evolution-donnees` (règles mesurables) ;
- les usages d'outils d'analyse **optionnels**, invoqués si l'outil est présent : `graphify-usage` (knowledge
  graph Graphify), `archify-usage` (analyse d'architecture et diagrammes Archify) ;
- le garde-fou `PreToolUse` (commandes destructives, chemins exclus, frontières de rôle).

Restent **propres à chaque projet** (créés par `/prisme:init-harness`) : `.claude/CLAUDE.md`, les skills
`conventions-<rôle>`, `docs/ARCHITECTURE.md`, `docs/adr/`, `.claude/PLANS.md` et, si besoin,
`.claude/hooks/role-boundaries.conf`.

---

## 🚀 Démarrer

### Installer sur son poste

```bash
claude plugin marketplace add vzwingma/prisme
claude plugin install prisme@vzwingma
```

Mise à jour : `claude plugin update prisme@vzwingma`. Activation par dépôt (`.claude/settings.json`) et sessions
cloud (claude.ai/customize/plugins) : voir [`PLUGIN.md`](PLUGIN.md).

### Utiliser dans un projet

1. Première fois dans le dépôt : `/prisme:init-harness` (analyse du code, `CLAUDE.md`, conventions par rôle).
2. Lancer l'orchestratrice : `claude --agent prisme:MAINa`, ou `/prisme:maina <besoin>` dans une session.
3. Travail ciblé sans workflow complet : `/prisme:arcos`, `/prisme:devon`, `/prisme:qalvin`, `/prisme:docly`.
4. Aide : `/prisme:maina-help`.

### Migrer depuis `vzw-agents`

Le plugin s'appelait `vzw-agents` jusqu'au 2026-12-17 : étapes de migration dans [`PLUGIN.md`](PLUGIN.md).

Sans plugin (copie manuelle des fichiers) : [`QUICK_START_CLAUDE.md`](QUICK_START_CLAUDE.md).

---

## 🧭 Source de vérité

- **`.claude/` est la source unique** (ADR 003) : agents, skills, hooks, settings et templates s'écrivent là.
- **`.github/` est généré** pour GitHub Copilot CLI par `scripts/sync-claude-to-github.ps1` : ne jamais l'éditer
  à la main. Les écarts propres à Copilot passent par des blocs `copilot-only` / `copilot-literal` ou un
  `SKILL.copilot.md` dans `.claude/` (ADR 005). Seuls `.github/workflows/` sont écrits à la main.
- **`.claude-plugin/`** déclare le plugin et la marketplace ; le manifeste pointe directement sur `.claude/` (ADR 006).
- Les Plans d'Action vivent dans `docs/plans/`, hors du chemin protégé `.claude/` (ADR 004).

---

## 📂 Structure du dépôt

```
.
├── .claude/                    # SOURCE : harnais Claude Code
│   ├── agents/                 # 8 agents (*.agent.md) + README
│   ├── skills/                 # 33 skills : commandes, procédures, conventions-<rôle> (templates)
│   ├── hooks/                  # guard.sh, hooks.json (plugin), role-boundaries.conf
│   ├── CLAUDE.md               # instructions de ce dépôt
│   ├── CLAUDE.template.md      # template pour les projets
│   ├── settings.json           # réglages de ce dépôt
│   ├── settings.template.json  # réglages à fusionner dans les projets
│   ├── PLANS.md                # guide des Plans d'Action
│   ├── CHANGELOG.md            # historique des agents
│   └── README.md               # coordination des agents
├── .claude-plugin/             # plugin.json (prisme) + marketplace.json (vzwingma)
├── .github/                    # GÉNÉRÉ : projection GitHub Copilot CLI (sauf workflows/)
├── docs/
│   ├── ARCHITECTURE.md         # architecture de ce dépôt
│   ├── ARCHITECTURE.template.md          # template d'architecture pour les projets
│   ├── ARCHITECTURE.copilot.template.md  # sa version Copilot (générée)
│   ├── adr/                    # décisions (001 → 006)
│   ├── plans/                  # Plans d'Action et rapports
│   └── audits/, diagrams/
├── scripts/                    # génération Copilot, contrôles, packaging, tests (PowerShell + bash)
├── tests/fixtures/             # application exemple pour les scénarios
├── LICENSE, NOTICE.md          # GPL v3 ou ultérieure ; exception pour les modèles, composants tiers
├── PLUGIN.md                   # installation, cloud et migration du plugin
├── QUICK_START_CLAUDE.md       # installation manuelle (Claude Code)
└── QUICK_START_COPILOT.md      # installation manuelle (Copilot, générée)
```

---

## 🛠️ Maintenir PRisMe

1. Modifier la source dans `.claude/` (agent : incrémenter sa ligne `> **Version**` + entrée `.claude/CHANGELOG.md`).
2. Régénérer Copilot : `./scripts/sync-claude-to-github.ps1`.
3. Contrôler : `./scripts/check-harness.ps1` (doit sortir en 0), `./scripts/tests/sync.tests.ps1`,
   `bash scripts/tests/guard.tests.sh`. La CI `harness-check` rejoue ces contrôles sur chaque PR.

Pas de `version` dans `plugin.json` : chaque commit de `main-ai` est une version du plugin.

---

## 📚 Documentation

- [`PLUGIN.md`](PLUGIN.md) : installation, activation par dépôt, cloud, migration
- [`.claude/README.md`](.claude/README.md) : rôles, relations entre agents, commandes
- [`.claude/PLANS.md`](.claude/PLANS.md) : Plans d'Action
- [`docs/ARCHITECTURE.md`](docs/ARCHITECTURE.md) : architecture du dépôt
- [`docs/adr/`](docs/adr/) : décisions d'architecture
- [`scripts/README.md`](scripts/README.md) : génération Copilot et packaging

---

## ⚖️ Licence

Copyright (C) 2026 Vincent Zwingmann. PRisMe est distribué sous [GNU GPL v3 ou ultérieure](LICENSE)
(`GPL-3.0-or-later`) : une version modifiée et redistribuée doit rester sous cette licence.

Les modèles que PRisMe copie dans un projet (instructions, conventions, plans, architecture, ADR) y sont libres
d'usage, et le projet lui-même n'est pas concerné : voir l'exception dans [`NOTICE.md`](NOTICE.md).
