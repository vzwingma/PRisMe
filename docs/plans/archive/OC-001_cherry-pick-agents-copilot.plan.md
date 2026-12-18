# Plan OC-001 — Cherry-pick des agents Copilot `feat/ai` → `main`

**Date :** 2026-06-18
**Statut :** ✅ Complété
**Origine :** plan OpenCode `001` (`.opencode/plans/`), renommé `OC-001` lors du rapatriement (AP 005, Phase 1)
**Agent :** 🔵 DEVon (exécuté via OpenCode)

> Plan reconstitué à la clôture à partir des 2 rapports de phase (seule trace d'origine), puis rapports retirés
> (règle d'archivage, issue #8). Rapports d'origine : historique git.

---

## Objectif Global

Récupérer sur `main` les agents, skills, instructions et prompts GitHub Copilot présents sur `feat/ai`,
puis aligner les agents Copilot sur la version v4.0 des agents OpenCode, sans modifier `.opencode/`.

---

## Phase 1 : Cherry-pick `feat/ai` → `main` ✅

**Livré :**
- `.github/agents/` : `Arcos`, `Devon`, `Docly`, `Qalvin` (frontmatter Copilot `description`, `name`, `model`, `tools`)
- `.github/skills/` : `adr-writing`, `caveman-default`, `copilotignore`, `fleet-guide`, `plan-creation`, `plan-phase-execution`
- `.github/instructions/` : 4 templates (`architect`, `dev`, `doc`, `qa`) avec `applyTo: "**"`
- `.github/prompts/` : `init-copilot-instructions`, `update-copilot-instructions`
- `.github/PLANS.md`, `.github/plans/README.md`

**Écarts :** agents récupérés en v3.1 (OpenCode en v4.0) → corrigé en Phase 2 ; fichiers `Mammouth/` récupérés
par erreur, retirés aussitôt ; skills Copilot sans `applyTo` (normal : invoqués à la demande).

## Phase 2 : Aligner les agents Copilot sur v4.0 ✅

**Livré :** 4 agents `.github/agents/` passés de v3.1 à v4.0 (corps repris de `.opencode/agents/`, changelog
ajouté, frontmatter Copilot et chemins `.github/` conservés). Modèles : ARCos et DEVon `Claude Sonnet 4.6`,
DOCly `GPT-5 mini`, QALvin `GPT-5.3-Codex`.

---

## Résultats finaux

| Critère | Résultat |
|---|---|
| 4 agents Copilot présents, frontmatter valide, sans `mode:`/`permission:` | ✅ |
| 6 skills, 4 templates d'instructions, 2 prompts présents | ✅ |
| Agents Copilot alignés v4.0 | ✅ |
| Aucun fichier `.opencode/` modifié | ✅ |
