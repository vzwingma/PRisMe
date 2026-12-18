# Plan 010 — Phase 1 (harnais) — Rapport

**Date :** 2026-12-18 · **Agent :** 🔵 DEVon (exécuté dans la session MAINa) · **Statut :** ✅ prête pour Gate #2

## Tâches

| Tâche | Résultat |
|---|---|
| T1.1 | `.claude/agents/{Uxia,Vigie,Metis}.agent.md` v1.0, `sonnet`, couleurs yellow / red / pink (pas de « brown » dans Claude Code), nom ASCII `METis` |
| T1.2 | `conventions-{ux,securite,metier}` (modèles à placeholders) ; commandes `/uxia`, `/vigie`, `/metis` (+ `SKILL.copilot.md`) |
| T1.3 | MAINa v1.12 (`sonnet`) : table des revues sur critère, « test d'abord », 4 délégations ; `gate-protocol` (preuves #0/#2/#3/#4, défaut réintroduit) ; modèle de plan (revues, exemples MÉTis) ; `maina-help` |
| T1.4 | ARCos v4.14, DEVon v4.12, QALvin v4.13, DOCly v4.10 (`haiku`) |
| T1.5 | Skills `format-externe`, `versions-et-nouveautes` (journal optionnel, G3) |
| T1.6 | Skills `ergonomie`, `performance` (rédigés depuis le résumé du fork, G2) ; sections « Performance », « Ergonomie », « Versions », « Revues spécialisées » dans les conventions |
| T1.7 | `role-boundaries.conf` (`deny *` ×3) ; `copilot-mapping.psd1` (`haiku` → `claude-haiku-4.5`) ; `check-harness.ps1` (agents de revue sans `edit`/`agent`) ; `init-harness`, `update-harness` |

Écart au plan : CHANGELOG, table `docs/ARCHITECTURE.md`, compteurs « 5 agents / 21 skills » et tables de
`.claude/agents/README.md` mis à jour dès la phase 1, car `check-harness.ps1` les contrôle. Prose de la doc
transverse (workflow, README) laissée à la phase 3.

## Preuves

| Commande | Résultat |
|---|---|
| `pwsh scripts/sync-claude-to-github.ps1` | `.github/` régénéré (8 agents, 31 skills) |
| `pwsh scripts/check-harness.ps1` | `0 erreur(s), 0 avertissement(s)` |
| `bash scripts/tests/guard.tests.sh` | `58 passed, 0 failed` |
| `pwsh scripts/tests/sync.tests.ps1` | `39 passed, 0 failed` |
| `pwsh scripts/tests/dist.tests.ps1` | `89 ok, 0 échec(s)` |
| `guard.sh` Write `src/x.ts` pour UXia / VIGIe / METis / `prisme:VIGIe` | exit 2 (refusé) ×4 ; UXia hors projet `/tmp/…` : exit 0 |
| grep `dotnet|blazor|.NET|MealPlanner|ProjetModele|AuthorizeView|DateDuJour` dans les ajouts `.claude/` | 0 occurrence |

## Risques

- `claude-haiku-4.5` non vérifié dans le catalogue Copilot CLI (valeur reprise du fork) : à sonder en session Copilot.
- Le hook ne couvre que `Edit` / `Write` / `NotebookEdit` : UXia, VIGIe, MÉTis ont `Bash` (lancer l'app, mesures),
  une écriture par le shell n'est pas bloquée par la frontière de rôle (consigne seulement) — limite connue du hook.
- UXia : outil de navigateur dépendant du projet (Playwright, navigateur intégré) → `conventions-ux`.

```yaml
handoff:
  status: done
  files: [".claude/agents/*", ".claude/skills/{conventions-ux,conventions-securite,conventions-metier,uxia,vigie,metis,format-externe,versions-et-nouveautes,ergonomie,performance}/", ".claude/hooks/role-boundaries.conf", "scripts/{copilot-mapping.psd1,check-harness.ps1}", ".github/ (généré)"]
  evidence: ["check-harness 0 erreur", "guard 58/58", "sync 39/39", "dist 89/89"]
  risks: ["modèle Copilot haiku non sondé", "écriture via Bash non couverte par le hook"]
  next: "🟢 QALvin — T2.1 à T2.3 après Gate #2"
```
