# 📋 Plans d'Action (Action Plans)

Bienvenue dans le répertoire des Plans d'Action (AP) de ce dépôt transverse. 

Chaque plan orchestre une initiative multi-phases coordonnée entre plusieurs agents (MAINa (⚫), ARCos (🟠 ARC), DEVon (🔵 DEV), QALvin (🟢 QUAL), DOCly (🟣 DOC)) et produit des rapports de suivi documentant l'exécution.

Cet index liste uniquement les plans et leur **statut global**.

> **Règle d'indexation :** ne pas détailler les phases dans ce fichier.  
> Les détails de phases restent dans les fichiers `*.plan.md` (et les rapports `*_reports/` tant que le plan est actif ;
> retirés à l'archivage, Gate #4).

---

## 📂 Plans Actifs / En Cours

| # | Nom | Statut | Date |
|---|-----|--------|------|
| 011 | [Guides optionnels « contrats d'API » et « évolution des données »](011_guides-contrats-api-evolution-donnees.plan.md) | 🔵 En cours — Gate #1 GO | 2026-12-18 |
| 008 | [Branches de distribution `dist/claude` et `dist/copilot`, version par release](008_branches-distribution.plan.md) | 🔵 En cours — Claude livré (v0.9.0), Copilot en revue | 2026-12-17 |

---

## 📋 Plans Archivés / Complétés

> Index unique (ADR 003, emplacement `docs/plans/` : ADR 004). Plans complétés rangés sous [`archive/`](archive/) (001-003 et OC-001 rapatriés de `.github/plans/` et `.opencode/plans/`).

| # | Nom | Statut | Date |
|---|-----|--------|------|
| 010 | [Intégrer les évolutions du fork : agents de revue UXia, VIGIe, MÉTis et « test d'abord »](archive/010_integration-fork-agents-revue.plan.md) | ✅ Complété | 2026-12-18 |
| 009 | [Outils d'analyse Graphify et Archify dans les agents](archive/009_outils-analyse-archify-graphify.plan.md) | ✅ Complété | 2026-12-18 |
| 007 | [Distribution du harnais en plugin Claude Code](archive/007_plugin-claude.plan.md) | ✅ Complété | 2026-12-14 |
| 006 | [Compatibilité Copilot du harnais Claude-first](archive/006_compatibilite-copilot.plan.md) | ✅ Complété — cible GitHub Copilot CLI seule | 2026-10-15 |
| 005 | [Refonte « Claude-first » du harnais](archive/005_claude-first.plan.md) | ✅ Complété | 2026-10-15 |
| 004 | [Analyse critique & remédiation infra agents](archive/004_analyse-critique-infra-agents.plan.md) | ✅ Complété | 2026-06-30 |
| 003 | [Agent maitre MAINa](archive/003_maina-orchestrateur.plan.md) | ✅ Complété | 2026-06-25 |
| 002 | [Rationalisation agents Copilot](archive/002_agent-rationalisation.plan.md) | ✅ Complété | 2026-06-25 |
| 001 | [Optimisation tokens Copilot CLI](archive/001_token-optimisation.plan.md) | ✅ Complété | 2026-06-23 |
| OC-001 | [Cherry-pick agents Copilot feat/ai → main (ex-OpenCode)](archive/OC-001_cherry-pick-agents-copilot.plan.md) | ✅ Complété | 2026-06-18 |

---

## 🚀 Comment Créer un Nouveau Plan

1. **Créer le fichier plan** : `docs/plans/<NO>_<nom>.plan.md`
   - Utiliser le numéro séquentiel suivant (ex: 004 après 003)
   - Suivre le format défini dans [`.claude/PLANS.md`](../../.claude/PLANS.md)

2. **Créer le dossier reporting** : `docs/plans/<NO>_reports/`
   - Contiendra les rapports de phase complétées

3. **Soumettre pour validation** au 👤 Développeur humain ou lead du projet

**Guide complet :** 📖 [`.claude/PLANS.md`](../../.claude/PLANS.md)

---

## 📚 Documentation Associée

- **Guide complet des Plans d'Action** : [`.claude/PLANS.md`](../../.claude/PLANS.md)
- **Instructions agent MAINa (⚫)** : [`.claude/agents/Maina.agent.md`](../../.claude/agents/Maina.agent.md)
- **Instructions agent DEVon (🔵 DEV)** : [`.claude/agents/Devon.agent.md`](../../.claude/agents/Devon.agent.md)
- **Instructions agent QALvin (🟢 QUAL)** : [`.claude/agents/Qalvin.agent.md`](../../.claude/agents/Qalvin.agent.md)
- **Instructions agent DOCly (🟣 DOC)** : [`.claude/agents/Docly.agent.md`](../../.claude/agents/Docly.agent.md)
- **Instructions agent ARCos (🟠 ARC)** : [`.claude/agents/Arcos.agent.md`](../../.claude/agents/Arcos.agent.md)
- **Instructions globales** : [`.claude/CLAUDE.md`](../../.claude/CLAUDE.md)

---

## ✅ Checklist pour un Plan Bien Structuré

Avant de créer un nouveau plan, vérifier :

- [ ] Titre explicite et objectif global clair
- [ ] Phases bien séparées (3-6 phases généralement)
- [ ] Chaque phase a contexte, critères de réussite, tâches
- [ ] Chaque tâche est numérotée T<N>.<M> avec :
  - [ ] Verbe d'action + objet
  - [ ] Fichiers précis
  - [ ] Scope explicite
  - [ ] Critères d'acceptation mesurables
  - [ ] Agent assigné
- [ ] Dépendances explicites et diagramme
- [ ] Critères de succès globaux (5-7 items)
- [ ] Plan d'exécution avec triggers

---

## 🤝 Contribution aux Plans

Pour contribuer ou modifier un plan existant :

1. **Ne pas modifier le fichier plan après son lancement** — créer un nouveau plan pour les changements majeurs
2. **Documenter dans le rapport** : Tout changement de scope ou nouvelle tâche découverte
3. **Notifier l'équipe** : Si un bloqueur ou risque est identifié
4. **Mettre à jour ce README** : Refléter le statut actuel des phases

---

**Gestionnaire des Plans :** MAINa (⚫) & 👤 Développeur humain
