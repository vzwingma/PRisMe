# Plan d'Action 008 — Branches de distribution `dist/claude` et `dist/copilot`, version par release

**Statut :** 🟡 Proposé — attente Gate #1 · **Date :** 2026-12-17 · **ADR :** [007](../adr/007-branches-distribution.md) (Proposée)

## Objectif

Le plugin `prisme@vzwingma` sert aujourd'hui tout le dépôt (Claude + Copilot + scripts + tests). Publier
deux branches générées, chacune limitée à son outil, mises à jour **uniquement** par une GitHub Action, et
porter un numéro de version (départ `0.9.0`) piloté par les releases GitHub.

## Décisions déjà prises (👤, 2026-12-17)

- Icône : statu quo (champ `icon` lu seulement par l'annuaire Anthropic).
- Version : `0.9.0` pour démarrer, synchronisée dans `plugin.json` par une Action de release.
- Contenu : option A, branche générée (plutôt que sous-dossier `.claude/` ou statu quo) ; idem pour Copilot.
- Branches générées protégées : seule l'Action de synchro peut y écrire.

## Conception proposée

- **Noms** : `dist/claude` et `dist/copilot` (un nom `claude` seul est impossible : il entre en conflit
  avec les branches de travail `claude/...`).
- **Contenu `dist/claude`** : `.claude-plugin/plugin.json` (version injectée), `.claude/` (agents, skills,
  hooks, modèles), `docs/ARCHITECTURE.template.md`, `docs/adr/ADR-TEMPLATE.md`, README, `PLUGIN.md`,
  `QUICK_START_CLAUDE.md`. Mêmes chemins qu'aujourd'hui : `hooks.json`, `guard.sh`, `/init-harness` inchangés.
  Exclus : `.github/`, `scripts/`, `tests/`, `docs/` hors modèles, `SKILL.copilot.md`, `CLAUDE.md` et
  `settings.json` propres au dépôt transverse.
- **Contenu `dist/copilot`** : la liste de `scripts/package-github.ps1` (`.github/agents|skills|instructions|hooks`,
  modèles, `QUICK_START_COPILOT.md`). Les listes de fichiers vivent à un seul endroit, partagé avec les scripts
  `package-*.ps1`.
- **Marketplace** : `marketplace.json` reste sur `main-ai` (branche par défaut, lue par claude.ai et par
  `claude plugin marketplace add vzwingma/prisme`). Seule la source de l'entrée change :
  `{ "source": "github", "repo": "vzwingma/prisme", "ref": "dist/claude" }`.
  **Projets consommateurs (Budget, Domotique) : aucun changement**, ils déclarent la marketplace, pas la branche.
- **Déclencheurs** : release GitHub publiée (tag `vX.Y.Z`) → la version `X.Y.Z` est écrite dans `plugin.json`
  de `dist/claude`, puis commit sur les deux branches ; `workflow_dispatch` pour une resynchro manuelle.
  Un push sur `main-ai` ne publie rien : la release est l'acte de livraison.
- **Protection** : ruleset GitHub sur `dist/*` (mise à jour, suppression et force-push interdits). Bypass :
  une **deploy key** en écriture dont la clé privée est un secret du dépôt, utilisée par l'Action. Le
  `GITHUB_TOKEN` ne peut pas contourner un ruleset sur un dépôt personnel.

## Critères d'acceptation

- `dist/claude` ne contient aucun fichier `.github/`, `scripts/`, `tests/` ; `claude plugin validate` passe dessus.
- Une release `v0.9.0` produit `"version": "0.9.0"` dans `plugin.json` de `dist/claude`.
- Un push manuel sur `dist/claude` est refusé ; l'Action réussit.
- `check-harness.ps1`, `sync.tests.ps1`, `guard.tests.sh` passent.

## Tâches

| Tâche | Agent | Contenu | Statut |
|---|---|---|---|
| T1 | DEVon | Listes de distribution partagées + script de construction d'une branche (`scripts/`) | ⏳ |
| T2 | DEVon | Workflow `.github/workflows/dist-branches.yml` (release + dispatch, deploy key) | ⏳ |
| T3 | DEVon | `marketplace.json` : source `github` + `ref: dist/claude` | ⏳ |
| T4 | QALvin | Tests du script de construction (contenu exact des deux branches, version injectée) | ⏳ |
| T5 | 👤 | Créer la deploy key + secret, le ruleset `dist/*`, publier la release `v0.9.0` | ⏳ |
| T6 | DOCly | `PLUGIN.md`, ADR 007 Acceptée, CHANGELOG, README, `QUICK_START_COPILOT.md` | ⏳ |

## Journal des gates

| Gate | Décision | Date |
|---|---|---|
| #0 Choix solution | ✅ GO option A (branche générée) + branche Copilot (👤) | 2026-12-17 |
| #1 Validation plan | ⏳ | — |
