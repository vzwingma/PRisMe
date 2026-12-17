# Plan d'Action 008 — Branches de distribution `dist/claude` et `dist/copilot`, version par release

**Statut :** 🔵 Phase 1 (Claude) livrée (PR #6, release v0.9.0) · Phase 2 (Copilot) en revue · **Date :** 2026-12-17 · **ADR :** [007](../adr/007-branches-distribution.md) (Proposée)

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
- **Contenu** : déclaré dans `scripts/dist-items.psd1`, construit par `scripts/build-dist-branch.ps1`
  (les scripts `package-*.ps1` gardent leurs propres listes, hors périmètre).
- **Marketplace** : `marketplace.json` reste sur `main-ai` (branche par défaut, lue par claude.ai et par
  `claude plugin marketplace add vzwingma/prisme`). Seule la source de l'entrée change :
  `{ "source": "github", "repo": "vzwingma/prisme", "ref": "dist/claude" }`.
  **Projets consommateurs (Budget, Domotique) : aucun changement**, ils déclarent la marketplace, pas la branche.
- **Déclencheurs** : release GitHub publiée (tag `vX.Y.Z`) → la version `X.Y.Z` est écrite dans `plugin.json`
  de chaque branche `dist/*`, puis commit (index séparé, `commit-tree` : le checkout n'est pas modifié) ; `workflow_dispatch` pour une resynchro manuelle.
  Un push sur `main-ai` ne publie rien : la release est l'acte de livraison.
- **Protection** : ruleset GitHub sur `dist/*` (mise à jour, suppression et force-push interdits). Bypass :
  une **deploy key** en écriture dont la clé privée est un secret du dépôt, utilisée par l'Action. Le
  `GITHUB_TOKEN` ne peut pas contourner un ruleset sur un dépôt personnel.

## Phase 2 — plugin GitHub Copilot CLI

Le 👤 veut un **plugin installable depuis une marketplace Copilot** (2026-12-17), pas une simple copie.
Format vérifié dans la [référence des plugins Copilot CLI](https://docs.github.com/en/copilot/reference/copilot-cli-reference/cli-plugin-reference) :

- **Marketplace Copilot séparée** : `.github/plugin/marketplace.json` sur `main-ai` (source
  `scripts/copilot-assets/plugin/`, projetée par le sync). Copilot CLI la lit **avant**
  `.claude-plugin/marketplace.json` ; Claude Code ne lit que `.claude-plugin/`. Même nom `vzwingma`, entrée
  `prisme` → `{ "source": "github", "repo": "vzwingma/prisme", "ref": "dist/copilot" }`.
  Installation : `copilot plugin marketplace add vzwingma/prisme` puis `copilot plugin install prisme@vzwingma`.
- **`dist/copilot`** : plugin au format *legacy* (chemins configurables) : manifeste `plugin.json` à la racine
  (source `scripts/dist/copilot-plugin.json` ; `agents: .github/agents/`, `skills: .github/skills/`,
  `hooks: .github/hooks/guard.json`, version injectée),
  plus `.github/instructions/`, modèles et `QUICK_START_COPILOT.md`. Même workflow (`matrix.target: [claude, copilot]`).
- **Vérifié avec Copilot CLI 1.0.128** : `copilot plugin install <dist/copilot construit>` → « Installed 14 skills »,
  version `v0.9.1` affichée ; `marketplace add` d'un dossier contenant les deux catalogues retient
  `.github/plugin/marketplace.json`.
- **Reste à vérifier en session authentifiée (👤)** : agents listés, garde-fou actif (`$COPILOT_HOOK_DIR` pointe
  sur le dossier du fichier de hook d'après le changelog Copilot), `/init-harness` lisant les modèles dans
  `~/.copilot/installed-plugins/vzwingma/prisme/`. Pas de préfixe de plugin sur les agents (« first-found
  wins » : une copie locale dans un projet masque le plugin).
- **Projets Copilot existants** : retirer leurs copies `.github/agents|skills|hooks` pour passer au plugin
  (décision 👤, projet par projet).

## Critères d'acceptation

- `dist/claude` ne contient aucun fichier `.github/`, `scripts/`, `tests/` ; `claude plugin validate` passe dessus.
- Une release `v0.9.0` produit `"version": "0.9.0"` dans `plugin.json` de `dist/claude`.
- Un push manuel sur `dist/claude` est refusé ; l'Action réussit.
- `check-harness.ps1`, `sync.tests.ps1`, `guard.tests.sh` passent.

## Tâches

| Tâche | Agent | Contenu | Statut |
|---|---|---|---|
| T1 | DEVon | `scripts/dist-items.psd1` + `scripts/build-dist-branch.ps1` | ✅ |
| T2 | DEVon | Workflow `.github/workflows/dist-branches.yml` (release + dispatch, deploy key) | ✅ |
| T3 | DEVon | `marketplace.json` : source `github` + `ref: dist/claude` | ✅ |
| T4 | QALvin | `scripts/tests/dist.tests.ps1` (54 assertions) + étape dans `harness-check.yml` | ✅ |
| T5 | DOCly | `PLUGIN.md` (releases, mise en place), `scripts/README.md`, CHANGELOG, ADR 007 | ✅ |
| T6 | 👤 | (fait) deploy key, ruleset `dist/*`, release `v0.9.0` | ✅ |
| T7 | DEVon | Phase 2 : cible `copilot` (`dist-items.psd1`, manifeste, `Dest`), marketplace `.github/plugin/`, matrice du workflow, `/init-harness` Copilot en mode plugin | ✅ |
| T8 | QALvin | `dist.tests.ps1` étendu (89 assertions) + essai Copilot CLI 1.0.128 | ✅ |
| T9 | DOCly | `PLUGIN.md`, `QUICK_START_COPILOT.md` (bloc `copilot-literal`), CHANGELOG, `scripts/README.md`, ADR 007 | ✅ |
| T10 | 👤 | Fusion, release suivante (ex. `v0.9.1`), test en session Copilot authentifiée | ⏳ |

## Journal des gates

| Gate | Décision | Date |
|---|---|---|
| #0 Choix solution | ✅ GO option A (branche générée) + branche Copilot (👤) | 2026-12-17 |
| #1 Validation plan, partie Claude | ✅ GO (👤) | 2026-12-17 |
| #2→#4 partie Claude | ✅ PR #6 fusionnée, release v0.9.0 publiée (👤) | 2026-12-17 |
| #1 Plan phase 2 (plugin Copilot) | ✅ GO (👤 : « fais pareil pour le plugin copilot ») | 2026-12-17 |
| #2→#4 phase 2 | ⏳ revue de la PR | — |
