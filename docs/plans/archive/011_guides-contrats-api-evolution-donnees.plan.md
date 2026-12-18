# Plan d'Action 011 — Guides optionnels « contrats d'API » et « évolution des données »

**Document :** `docs/plans/archive/011_guides-contrats-api-evolution-donnees.plan.md`
**Date de création :** 2026-12-18
**Statut :** ✅ Complété
**Objectif Prioritaire :** MEDIUM
**Issues :** [#13](https://github.com/vzwingma/PRisMe/issues/13) (contrats d'API), [#14](https://github.com/vzwingma/PRisMe/issues/14) (évolution des données)
**ADR associé :** aucun nouveau — même forme que les guides `ergonomie` / `performance`, déjà décidée
([ADR 009](../../adr/009-agents-revue-specialises.md), plan 010 G1)

---

## 🎯 Objectif Global

Suite de l'analyse ARCos du plan 010 (T3.4) : ajouter deux guides **optionnels**, génériques (aucune techno), aux
règles **mesurables**, sur le modèle de `ergonomie` et `performance` :

- `contrats-api` — API **fournies** par le projet (côté consommateur : `format-externe`, inchangé) ;
- `evolution-donnees` — changements de schéma et migrations de données stockées.

Écrits dans `.claude/` (source unique, ADR 003), projetés vers `.github/` par la synchro.

Outcomes mesurables :
- 2 skills `.claude/skills/{contrats-api,evolution-donnees}/SKILL.md`, non préchargés, chacun avec check-list
  « critère / qui / preuve » ;
- valeurs projet dans `conventions-<rôle>` (sections « Contrats d'API », « Évolution des données ») ;
- agents lecteurs pointant vers le guide (versions incrémentées, CHANGELOG) ;
- `sync-claude-to-github.ps1` puis `check-harness.ps1` : 0 erreur ; tests existants verts.

### Solution retenue (Gate #0) — option A, GO 👤 2026-12-18

| Option | Description | Avantages | Inconvénients |
|---|---|---|---|
| **A (recommandée)** | 2 skills séparés `contrats-api` et `evolution-donnees` | Même forme que `ergonomie` / `performance` ; chaque agent n'invoque que ce qui le concerne ; projet sans API ou sans stockage → un seul guide « sans objet » | 2 entrées de plus dans les listes de skills |
| B | 1 skill commun « interfaces et données » | 1 seule entrée | Mélange deux sujets aux lecteurs différents (VIGIe ne lit que la partie données) ; skill plus long chargé pour rien |
| C | Compléter `performance` et `format-externe` | Aucun nouveau skill | `performance` déborde de son sujet ; `format-externe` est côté consommateur, à l'inverse de #13 |

---

## 🛠️ Phases

### Phase 1 — Harnais : skills, conventions, agents — ✅ Livrée
**Preuves :** synchro 57 fichiers, `check-harness` 0 erreur (33 skills), tests compatibility 80/80, sync 39/39, dist 89/89, guard 67/67 ; grep techno : 0.
**Écart :** CHANGELOG, versions dans `docs/ARCHITECTURE.md`, compteurs « 33 skills » et index des plans mis à jour dès la phase 1 (contrôlés par `check-harness`), comme au plan 010 ; `.claude/agents/README.md` : VIGIe « 8 points de contrôle ».
**Contexte :** tout s'écrit dans `.claude/` ; `.github/` régénéré par `scripts/sync-claude-to-github.ps1`.
**Critères de réussite :**
- 2 skills créés, `user-invocable: false`, aucun mot de techno (`grep -riE "dotnet|blazor|\.NET|java|spring|sql server|postgres|mongo" .claude/skills/{contrats-api,evolution-donnees}` : 0)
- chaque règle vérifiable par une mesure, un test ou une preuve écrite
- synchro + `check-harness.ps1` : 0 erreur

#### T1.1 - Créer le skill `contrats-api` (#13)
- **Agent :** 🔵 DEVon · **Fichier(s) :** `.claude/skills/contrats-api/SKILL.md`
- **Couvrir :** forme des erreurs (statut, corps, code stable) ; pagination et bornes ; versionnage et changements
  cassants ; idempotence des écritures ; délais et réessais ; tests de contrat (QALvin) ; check-list.
- **Lecteurs :** ARCos (cadrage), DEVon, QALvin.

#### T1.2 - Créer le skill `evolution-donnees` (#14)
- **Agent :** 🔵 DEVon · **Fichier(s) :** `.claude/skills/evolution-donnees/SKILL.md`
- **Couvrir :** migration rétrocompatible (déploiement en deux temps) ; retour arrière testé (aller puis retour) ;
  volumes et durée estimés ; données existantes reprises ; aucune perte sans décision du 👤 ; données privées (VIGIe) ;
  check-list.
- **Lecteurs :** ARCos, DEVon, QALvin, VIGIe.

#### T1.3 - Conventions par rôle
- **Agent :** 🔵 DEVon · **Fichier(s) :** `.claude/skills/conventions-{architect,dev,qa}/SKILL.md` (2 sections),
  `conventions-securite/SKILL.md` (section « Évolution des données »)
- **Acceptation :** placeholders `[...]`, une ligne « Complète le skill … », section supprimable si sans objet.

#### T1.4 - Agents lecteurs et outillage
- **Agent :** 🔵 DEVon · **Fichier(s) :** `.claude/agents/{Arcos,Devon,Qalvin,Vigie}.agent.md` (mention + version),
  `.claude/skills/init-harness/SKILL.md` (sections transverses), `scripts/tests/eval-copilot-scenarios.ps1`
  (skills attendus)
- **Acceptation :** synchro + `check-harness` verts ; aucun `.github/` édité à la main.

### Phase 2 — Tests — ✅ Livrée
**Preuves :** `.github/skills/{contrats-api,evolution-donnees}/SKILL.md` projetés (renvois `conventions-<rôle>` → `.github/instructions/roles/*.md`, comme `performance`) ; compatibility 80/80, sync 39/39, dist 89/89, guard 67/67 ; CI PR #16 verte (Check, GitGuardian). Scénario S1 Copilot (`eval-copilot-scenarios.ps1`) attend les 2 skills : à lancer sur un poste authentifié.
#### T2.1 - Vérifier la projection et la cohérence
- **Agent :** 🟢 QALvin · **Commandes :** `scripts/tests/*.tests.ps1`, `scripts/tests/guard.tests.sh`, `check-harness.ps1`
- **Couvrir :** les 2 skills projetés dans `.github/skills/` ; tests existants verts.

### Phase 3 — Documentation — ✅ Livrée
**Preuves :** `.claude/CLAUDE.md` (table des skills), `README.md`, `docs/ARCHITECTURE.md` (historique AP 011), CHANGELOG (phase 1), index des plans ; synchro + `check-harness` 0 erreur.
#### T3.1 - Vue transverse et CHANGELOG
- **Agent :** 🟣 DOCly · **Fichier(s) :** `.claude/CLAUDE.md`, `README.md`, `docs/ARCHITECTURE.md`,
  `.claude/CHANGELOG.md`, `docs/plans/README.md`
- **Acceptation :** guides listés partout où `ergonomie` / `performance` le sont ; entrée CHANGELOG `Unreleased`.

---

## 📊 Résumé par Agent

| Agent | Tâches | Livrable |
|---|---|---|
| 🔵 DEVon | T1.1 – T1.4 | 2 skills, conventions, agents, outillage |
| 🟢 QALvin | T2.1 | Synchro, cohérence, tests verts |
| 🟣 DOCly | T3.1 | Doc transverse, CHANGELOG, index |

---

## 📍 Dépendances entre Phases

```
Gate #0 (option A/B/C) + Gate #1 (plan)
    ↓
Phase 1 (T1.1 ∥ T1.2, puis T1.3, T1.4) → Gate #2
    ↓
Phase 2 → Gate #3
    ↓
Phase 3 → Gate #4 → archivage, fermeture #13 et #14
```

---

## ✅ Critères de Succès Globaux

1. 2 skills génériques, optionnels, non préchargés, projetés en `.github/skills/`
2. Chaque règle a une preuve attendue (check-list critère / qui / preuve)
3. Valeurs projet dans `conventions-<rôle>`, jamais dans le skill
4. `check-harness.ps1` : 0 erreur ; tests existants verts
5. Issues #13 et #14 fermées par la PR

---

## 🚦 Journal des gates

| Gate | Date | Objet | Décision 👤 | Notes |
|---|---|---|---|---|
| #0 + #1 | 2026-12-18 | Forme des guides + plan 011 | ✅ GO | Option A : 2 skills séparés ; pas de nouvel ADR |
| #2 | 2026-12-18 | Validation code phase 1 | ✅ GO | check-harness 0 erreur, 33 skills |
| #3 | 2026-12-18 | Validation tests phase 2 | ✅ GO | Tests et CI verts ; S1 Copilot à lancer sur poste || #4 | 2026-12-18 | Validation doc + clôture | ✅ GO | Plan archivé ; issues fermées par la fusion de la PR #16 |

---

## 🧾 Bilan

- **Livré** : skills optionnels `contrats-api` (7 règles + check-list) et `evolution-donnees` (6 règles +
  check-list), non préchargés ; sections « Contrats d'API » / « Évolution des données » des
  `conventions-{architect,dev,qa}` (+ `conventions-securite`) ; ARCos v4.15, DEVon v4.13, QALvin v4.14, VIGIe v1.1
  (8 points de contrôle) ; `init-harness`, scénario S1 Copilot, doc transverse.
- **Preuves** : `check-harness` 0 erreur (33 skills) ; compatibility 80/80, sync 39/39, dist 89/89, guard 67/67 ;
  CI PR #16 verte. Pas de dossier de rapports (phases courtes, preuves dans le plan).
- **Limites ouvertes** : scénario S1 Copilot (skills attendus) à lancer sur un poste authentifié.
