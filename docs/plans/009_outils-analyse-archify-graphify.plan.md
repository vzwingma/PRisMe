# Plan d'Action 009 — Outils d'analyse Graphify et Archify dans les activités des agents

**Statut :** 🔵 En revue (PR) · **Date :** 2026-12-18 · **Issue :** [#4](https://github.com/vzwingma/prisme/issues/4) · **ADR :** [008](../adr/008-outils-analyse-optionnels.md) (Proposée)

## Objectif

Rendre Graphify (knowledge graph) et Archify (analyse d'architecture, diagrammes) utilisables par les 5 agents de
tout projet PRisMe, sur le modèle de Gestion de Budget serverless, sans les imposer : outils optionnels, règles
génériques dans le plugin, valeurs propres au projet dans les conventions.

## Conception (option A, Gate #0)

- **Skills génériques** `graphify-usage`, `archify-usage` (`user-invocable: false`, non préchargés) : détection,
  emplacements, commandes, usage par rôle, limites. Projetés pour Copilot par le sync habituel.
- **Agents** : une ligne dans « Spécificités projet » → invoquer le skill si l'outil est présent.
- **Conventions** (5 templates) : section « Outils d'analyse » (placeholders `[CHEMIN_ARCHIFY]`,
  `[LANGAGE_ARCHIFY]`, `[CONFIG_ARCHIFY]`, `[GOD_NODES]`, `[RÉFÉRENCE_FINDINGS_ARCHIFY]`…).
- **`gate-protocol`** : revue avant Gate #2 enrichie si les outils existent.
- **`/init-harness`** (Claude + Copilot) : détection, ignores (`graphify-out/`, `.archify/*` sauf configs),
  `.graphifyignore`, `.archify/analysis.config.json` proposé depuis `conventions-architect`, rien installé.
- **`/update-harness`** : écarts outils ↔ conventions, skills projet en double.

## Décisions de cadrage (👤, 2026-12-18)

1. Outils optionnels ; tout agent peut **proposer** leur installation au 👤, sans l'installer lui-même.
2. Les agents peuvent **proposer** la mise à jour du graphe ou d'une analyse de référence lorsqu'ils sont anciens
   ou après une grosse modification ; exécution = décision 👤. ARCos et DOCly (sans `Bash`) passent par MAINa.
3. Release suivante en `0.10.0` (nouvelle fonctionnalité).

## Critères d'acceptation

- Projet sans outils : comportement des agents inchangé (pointeur conditionnel uniquement).
- Les 2 skills présents dans `.claude/skills/` et projetés dans `.github/skills/` ; `sync -Check` vert.
- `check-harness.ps1` : 0 erreur ; `sync.tests.ps1`, `dist.tests.ps1`, `guard.tests.sh` verts.
- Agents modifiés : version incrémentée + entrée `CHANGELOG.md`.

## Tâches

| Tâche | Agent | Contenu | Statut |
|---|---|---|---|
| T1 | DEVon | Skills `graphify-usage`, `archify-usage` | ✅ |
| T2 | DEVon | Agents (pointeur + version), conventions (section outils), `gate-protocol` | ✅ |
| T3 | DEVon | `init-harness` (Claude + Copilot), `update-harness`, `CLAUDE.template.md` | ✅ |
| T4 | QALvin | Sync `.github/`, `check-harness`, tests existants | ✅ |
| T5 | DOCly | CHANGELOG, README, `PLUGIN.md`, `docs/ARCHITECTURE.md`, `CLAUDE.md`, ADR 008 | ✅ |
| T6 | 👤 | Revue PR, release `v0.10.0`, migration Budgets serverless (retrait des skills projet en double) | ⏳ |

## Journal des gates

| Gate | Décision | Date |
|---|---|---|
| #0 Choix solution | ✅ GO option A : deux skills génériques plugin (👤) | 2026-12-18 |
| #1→#4 | ⏳ revue de la PR (plan, code et doc livrés ensemble) | — |
