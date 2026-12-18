# Plan 010 — Phase 3 (documentation) — Rapport

**Date :** 2026-12-18 · **Agents :** 🟣 DOCly (T3.1, T3.2), 🟠 ARCos (T3.4), exécutés dans la session MAINa · **Statut :** ✅ prête pour Gate #4

## Tâches

| Tâche | Résultat |
|---|---|
| T3.1 | `.claude/CLAUDE.md`, `.claude/CLAUDE.template.md` (199 lignes), `README.md`, `.claude/README.md`, `.claude/agents/README.md`, `QUICK_START_CLAUDE.md`, `docs/ARCHITECTURE.md` : 8 agents, workflow avec revues sur critère et « test d'abord », commandes `/uxia` `/vigie` `/metis`, nouveaux skills, projection `haiku` |
| T3.2 | CHANGELOG (section transverse + entrées par agent, phase 1) ; ADR 009 `Acceptée` (Gate #1) ; index des plans |
| T3.3 | Release `v1.0.0` : à publier par 👤 après fusion (Action `dist-branches`) |
| T3.4 | Analyse ci-dessous |

## T3.4 — Autres guides ? (🟠 ARCos)

| Candidat | Déjà couvert par | Verdict |
|---|---|---|
| Accessibilité | skill `ergonomie` § 4, 6 | Non : déjà mesurable |
| Sécurité applicative | 🔴 VIGIe (7 points) | Non |
| **Contrats d'API** (erreurs, pagination, versionnage, idempotence, délais) | partiellement `performance` § 3, `format-externe` (côté consommateur) | **Candidat** : règles côté fournisseur absentes ; lu par ARCos, DEVon, QALvin |
| **Évolution des données** (migrations rétrocompatibles, retour arrière, volumes) | `performance` § 1 (volumes seulement) | **Candidat** : risque élevé, critères vérifiables (migration aller/retour testée) |
| Observabilité (journaux, métriques, traces) | rien | Plus tard : dépend fortement de la plateforme du projet |
| Internationalisation | rien | Non : aucun projet consommateur multilingue connu |

Recommandation : ouvrir une issue par candidat retenu (`api`, `evolution-donnees`), traitée en plan séparé, même
forme que `ergonomie` / `performance` (skill optionnel + section des conventions).

## Preuves

| Commande | Résultat |
|---|---|
| `pwsh scripts/sync-claude-to-github.ps1` | `.github/` régénéré |
| `pwsh scripts/check-harness.ps1` | `0 erreur(s), 0 avertissement(s)` |
| `grep -rn "5 agents"` hors archives / CHANGELOG / ADR historiques | 0 occurrence |

```yaml
handoff:
  status: done
  files: [".claude/CLAUDE.md", ".claude/CLAUDE.template.md", "README.md", ".claude/README.md", ".claude/agents/README.md", "QUICK_START_CLAUDE.md", "docs/ARCHITECTURE.md", ".github/ (généré)"]
  evidence: ["check-harness 0 erreur 0 avertissement"]
  risks: ["S7/S8 et éval Copilot à lancer sur poste authentifié", "release v1.0.0 à publier par 👤"]
  questions: ["Ouvrir les issues « guide API » et « guide évolution des données » ?"]
  next: "⚫ MAINa — Gate #4 puis archivage du plan"
```
