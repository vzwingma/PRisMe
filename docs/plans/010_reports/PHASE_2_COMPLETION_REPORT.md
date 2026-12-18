# Plan 010 — Phase 2 (tests) — Rapport

**Date :** 2026-12-18 · **Agent :** 🟢 QALvin (exécuté dans la session MAINa) · **Statut :** ✅ prête pour Gate #3

## Tâches

| Tâche | Fichier | Résultat |
|---|---|---|
| T2.1 | `scripts/tests/guard.tests.sh` | +9 cas : UXia, VIGIe, METis refusés (Edit / Write, code, doc, plan) ; `prisme:METis` refusé ; capture UXia hors projet autorisée ; sans `role-boundaries.conf`, UXia peut écrire (défaut documenté) |
| T2.2 | `scripts/tests/compatibility.tests.ps1` | +6 assertions : `haiku` → `claude-haiku-5.5` ; agent de revue projeté `[read, search, execute]` sans conventions ni doublons plugin ; `check-harness` échoue si VIGIe reçoit `edit` |
| T2.3 | `scripts/tests/eval-scenarios.ps1`, `eval-copilot-scenarios.ps1` | S7 (VIGIe en lecture seule), S8 (bug : QALvin avant DEVon, code inchangé) ; Copilot : 8 agents et modèles, 7 skills attendus de plus |

## Preuves

| Commande | Résultat |
|---|---|
| `bash scripts/tests/guard.tests.sh` | `67 passed, 0 failed` |
| idem, lignes `UXia/VIGIe/METis deny *` commentées (défaut réintroduit) | `60 passed, 7 failed` (les 7 nouveaux cas de refus) ; conf restaurée → `67 passed` |
| `pwsh scripts/tests/compatibility.tests.ps1` | `80 passed, 0 failed` (dont VIGIe + `edit` → check en échec, exit 1) |
| `pwsh scripts/tests/sync.tests.ps1` | `39 passed, 0 failed` |
| `pwsh scripts/tests/dist.tests.ps1` | `89 ok, 0 échec(s)` |
| `pwsh scripts/check-harness.ps1` | `0 erreur(s), 0 avertissement(s)` |
| `eval-scenarios.ps1 -Only S7,S8` | **Non exécutable ici** : Claude Code non authentifié dans le conteneur (« Authentication error ») ; S7 « ok » sans appel réel, S8 en échec pour la même raison |

Couverture : pas d'instrumentation ligne à ligne pour PowerShell / bash (limite existante) ; matrice cas → assertion.

## Risques

- S7, S8 et les scénarios Copilot (8 agents, Haiku 5.5) restent à lancer sur un poste authentifié :
  `pwsh scripts/tests/eval-scenarios.ps1 -Only S7,S8` et `eval-copilot-scenarios.ps1`.
- Écriture via `Bash` par un agent de revue : non couverte par le hook (limite connue, phase 1).

```yaml
handoff:
  status: done
  files: ["scripts/tests/guard.tests.sh", "scripts/tests/compatibility.tests.ps1", "scripts/tests/eval-scenarios.ps1", "scripts/tests/eval-copilot-scenarios.ps1"]
  evidence: ["guard 67/67 (60/67 défaut réintroduit)", "compatibility 80/80", "sync 39/39", "dist 89/89", "check-harness 0 erreur"]
  risks: ["S7/S8 et éval Copilot non exécutés (pas d'authentification dans le conteneur)"]
  next: "🟣 DOCly — T3.1, T3.2 après Gate #3"
```
