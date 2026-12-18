# Plan d'Action 010 — Intégrer les évolutions du fork : agents de revue UXia, VIGIe, MÉTis et « test d'abord »

**Document :** `docs/plans/archive/010_integration-fork-agents-revue.plan.md`
**Date de création :** 2026-12-18
**Statut :** ✅ Complété
**Objectif Prioritaire :** HIGH
**ADR associé :** [`docs/adr/009-agents-revue-specialises.md`](../../adr/009-agents-revue-specialises.md) — `Acceptée` (Gate #1, 2026-12-18)

---

## 🎯 Objectif Global

Un fork du harnais (ancienne nomenclature, base MAINa v1.4 / ARCos v4.7 / DEVon v4.3 / QALvin v4.4 / DOCly v4.3,
source `.github/` → `.claude/`) a ajouté trois agents de revue, un correctif « test d'abord », deux skills, des
guides lus par les agents et un choix de modèle par rôle. Objectif : reprendre dans PRisMe ce que 👤 a retenu,
**écrit dans `.claude/` (source unique, ADR 003) puis projeté vers `.github/` par la synchro existante**, sans rien
de propre à une technologie (.NET, Blazor…).

Outcomes mesurables :
- 8 agents dans `.claude/agents/`, projetés en 8 `.github/agents/*.agent.md` ; `check-harness.ps1` vert.
- Workflow MAINa : consultation UXia / VIGIe / MÉTis sur critère, correctif « test d'abord », contrôle version au Gate #4.
- Skills `format-externe` et `versions-et-nouveautes` génériques (aucune mention de pile technique ni de projet).
- Release plugin `v1.0.0` (Claude + Copilot) avec les 3 nouveaux agents.

### Delta fork → PRisMe et décisions 👤 (cadrage 2026-12-18)

Sources : document d'évolutions du fork (17/12/2026) + export `agents-et-skills` (59 fichiers, `.github/` et `.claude/`).

| # | Évolution du fork | Décision 👤 | Traitement PRisMe |
|---|---|---|---|
| 1 | 🟡 UXia, 🔴 VIGIe, 🟤 MÉTis (revues sur critère) | ✅ Intégrer, même logique | Agents `.claude/`, conventions par rôle, commandes, hook, synchro |
| 2a | Workflow MAINa : consultation sur critère, délégations « Vers UXia/VIGIe/MÉTis » | ✅ | `Maina.agent.md`, `gate-protocol`, modèle de plan |
| 2b | Correctif « test d'abord » (QALvin avant DEVon) | ✅ | MAINa, DEVon, QALvin, `gate-protocol` |
| 2c | Parcours court (3 gates A/B/C) | ❌ Non repris | Détail en annexe A pour mémoire |
| 2d | Récit par thème `docs/historique/` | ❌ Non (les plans archivés suffisent) | — |
| 2e | Dernier gate : version + CHANGELOG + journal des nouveautés | ✅ (via skill 3b) | `gate-protocol` Gate #4 |
| 3a | Skill `format-externe` | ✅ | Nouveau skill générique |
| 3b | Skill `versions-et-nouveautes` | ✅ | Nouveau skill générique, valeurs dans `conventions-orchestrator` |
| 4 | Évolutions ARCos/DEVon/QALvin/DOCly (volumes chiffrés, perf. accès données, budget de requêtes, « prouver en réintroduisant le défaut ») | ✅ | Agents + guide performance (voir point ouvert G1) |
| 5 | Modèles : MAINa `sonnet`, DOCly `haiku`, nouveaux agents `sonnet` | ✅ | Frontmatter + `ModelMap` Copilot (`haiku`) |
| 6 | Couche Claude enveloppant `.github/` | ❌ Inverse dans PRisMe | Rien : `.claude/` reste la source, synchro existante |
| 7 | Synchro entre dépôts (`synchro_communs.py`, `/synchro-agents`) | ❌ Ignorer | Distribution par plugin (ADR 006/007) |
| 8 | Guides `docs/ergonomie.md`, `docs/performance.md` | ✅ Idée retenue, forme à décider | Point ouvert G1 + tâche T3.5 (autres guides ?) |
| 9 | Écarts : adaptations .NET, ajouts à `principes-codage` | ❌ Rien de spécifique à une techno ; `principes-codage` inchangé | — |

### Solution retenue (Gate #0)

Option unique pour l'architecture des agents (cohérente ADR 003, 008) : agents **en lecture seule sur le dépôt**,
consultés par MAINa **sur critère** (jamais systématiquement), valeurs projet dans un skill
`conventions-<rôle>` (pattern PRisMe), et non dans `instructions/roles/*.md` du fork. Restent à trancher au Gate #0 :

- **G1 — Forme des guides ergonomie / performance** — ✅ tranché 2026-12-18 : skills optionnels ( skills génériques optionnels
  `ergonomie` et `performance`, non préchargés, invoqués par les agents concernés ; valeurs et écarts du projet
  dans `conventions-<rôle>` ; même modèle qu'ADR 008). Alternative : modèles `docs/*.template.md` copiés par
  `/init-harness` dans chaque projet.
- **G2 — Contenu des guides** — ✅ 2026-12-18 : rédigés à partir du résumé § 8 (fichiers non fournis). Les fichiers `docs/ergonomie.md` et `docs/performance.md` du fork ne sont pas
  dans l'export. Les fournir, ou les rédiger à partir du résumé § 8 du document d'évolutions.
- **G3 — Journal des nouveautés** — ✅ 2026-12-18 : règles 1-2 (SemVer, CHANGELOG) toujours, règles 3-6 (journal
  JSON + test bloquant) seulement si le projet l'active dans `conventions-orchestrator`.

---

## 🛠️ Phases

### Phase 1 — Harnais : agents, skills, workflow — ✅ Livrée
**Rapport :** [PHASE_1](https://github.com/vzwingma/PRisMe/blob/e65789a2c5bf25bb6bd005709f51bf01cc59b8bb/docs/plans/010_reports/PHASE_1_COMPLETION_REPORT.md) — check-harness 0 erreur ; écart : compteurs et tables contrôlés mis à jour dès la phase 1
**Contexte :** tout s'écrit dans `.claude/` ; `.github/` est régénéré (`scripts/sync-claude-to-github.ps1`), jamais édité.
**Critères de réussite :**
- ✅ 8 agents `.claude/agents/*.agent.md` avec `> **Version**`, couleur, modèle et skills préchargés
- ✅ `pwsh scripts/sync-claude-to-github.ps1` puis `pwsh scripts/check-harness.ps1` : 0 erreur
- ✅ `grep -riE "dotnet|blazor|\.NET|MealPlanner|ProjetModele" .claude/` : 0 occurrence nouvelle
- ✅ Hook : UXia, VIGIe, MÉTis ne peuvent écrire aucun fichier du dépôt

#### T1.1 - Créer les agents 🟡 UXia, 🔴 VIGIe, 🟤 MÉTis
- **Agent :** 🔵 DEVon
- **Fichier(s) :** `.claude/agents/Uxia.agent.md`, `Vigie.agent.md`, `Metis.agent.md`
- **Implémenter :**
  - Reprise du fond du fork (rôle, moments d'intervention, méthode, livrable classé bloquant / à corriger /
    suggestion / hors périmètre, bloc `handoff` avec `files` vide et bloquants dans `risks`), au format PRisMe
    (frontmatter Claude, blocs `claude-only` / `copilot-only`, section « Spécificités projet » → `conventions-<rôle>`).
  - Modèle `sonnet`. Outils : VIGIe, MÉTis `Read, Grep, Glob, Bash, Skill` ; UXia idem + `WebFetch` (lancer
    l'application, captures Playwright/navigateur hors dépôt). Pas d'`Agent`, pas d'`Edit`/`Write`.
  - Skills préchargés : `conventions-<rôle>`, `plan-phase-execution` ; VIGIe + `format-externe`.
  - Retirer toute référence technique du fork (`<AuthorizeView>`, `Migrations.Tests`, `DateDuJour`, ADR-004…).
- **Acceptation :** 3 fichiers, `check-harness` vert, aucune mention de pile technique.

#### T1.2 - Créer les conventions et commandes des nouveaux rôles
- **Agent :** 🔵 DEVon
- **Fichier(s) :** `.claude/skills/conventions-{ux,securite,metier}/SKILL.md` (modèles à placeholders, comme
  les 5 existants), `.claude/skills/{uxia,vigie,metis}/SKILL.md` + `SKILL.copilot.md` (modèle `/arcos`)
- **Implémenter :** conventions = largeurs, thèmes, lancement de l'app, comptes de test (UX) ; isolation, secrets,
  services externes, décisions en statu quo (sécurité) ; sources des règles, expert humain, précisions (métier).
  Commandes `/uxia`, `/vigie`, `/metis` = audit hors workflow.
- **Acceptation :** synchro produit `.github/instructions/roles/{ux,securite,metier}.template.md` et 3 skills Copilot.

#### T1.3 - Faire évoluer le workflow ⚫ MAINa
- **Agent :** 🔵 DEVon
- **Fichier(s) :** `.claude/agents/Maina.agent.md` (v1.12), `.claude/skills/gate-protocol/SKILL.md`,
  `.claude/skills/plan-creation/templates/plan.template.md`, `.claude/skills/maina-help/SKILL.md`
- **Implémenter :**
  - Critères de consultation : UXia si écran créé/modifié (cadrage avec ARCos + revue avant Gate #2) ; VIGIe si
    accès, données privées, secrets, service externe ou valeur externe stockée (revue avant Gate #2, avis au
    cadrage si modèle d'accès change) ; MÉTis si règle métier documentée (exemples chiffrés au cadrage, vérification
    avant Gate #3).
  - Correctif « test d'abord » : après Gate #1, QALvin écrit le test qui reproduit le bug et montre son échec ;
    DEVon corrige sans modifier ce test ; QALvin complète les cas voisins. Bug non reproductible → dit au 👤.
  - Délégations « Vers UXia », « Vers VIGIe », « Vers MÉTis », « Vers QALvin (correctif) ».
  - `gate-protocol` : preuves Gate #2 = rapports UXia/VIGIe joints + test rouge puis vert ; Gate #3 = rapport
    MÉTis ; principe « un correctif ou garde-fou se prouve en réintroduisant le défaut » ; Gate #4 = version,
    CHANGELOG (et journal si activé) cohérents.
  - Modèle de plan : section « Revues spécialisées » (critères cochés) et exemples d'acceptation MÉTis.
  - Modèle `sonnet` (décision 5).
- **Acceptation :** workflow MAINa lisible de bout en bout ; aucune revue sautée si son critère est rempli.

#### T1.4 - Faire évoluer ARCos, DEVon, QALvin, DOCly
- **Agent :** 🔵 DEVon
- **Fichier(s) :** `.claude/agents/{Arcos,Devon,Qalvin,Docly}.agent.md`
- **Implémenter :**
  - ARCos : signale format externe (capture = 1re tâche), prévoit VIGIe/UXia/MÉTis, volumes chiffrés au cadrage
    et listes bornées.
  - DEVon : reçoit un test rouge et corrige sans le modifier ; `format-externe` ; version + CHANGELOG à chaque
    `feat`/`fix` ; règles de performance (via guide, G1).
  - QALvin : intervient avant DEVon pour un correctif ; tests depuis la capture ; test de budget de requêtes
    (via guide, G1) ; prouve un garde-fou en réintroduisant le défaut.
  - DOCly : relit CHANGELOG/journal selon `versions-et-nouveautes` ; modèle `haiku` (décision 5).
  - Version de chaque agent incrémentée.
- **Acceptation :** 4 agents versionnés, `check-harness` vert.

#### T1.5 - Créer les skills `format-externe` et `versions-et-nouveautes`
- **Agent :** 🔵 DEVon
- **Fichier(s) :** `.claude/skills/format-externe/SKILL.md`, `.claude/skills/versions-et-nouveautes/SKILL.md`
- **Implémenter :** procédure du fork en 6 étapes (format externe) et règles 1-6 (versions), neutralisées : ni
  anecdote projet, ni framework ; valeurs (fichier de version, chemins, test) dans `conventions-orchestrator` /
  `conventions-dev`. Journal optionnel selon G3.
- **Acceptation :** 2 skills projetés en `.github/skills/`, 0 mention de pile technique.

#### T1.6 - Guides ergonomie et performance (forme selon G1)
- **Agent :** 🔵 DEVon
- **Fichier(s) :** `.claude/skills/{ergonomie,performance}/SKILL.md` (optionnels, non préchargés, G1) + section
  « Ergonomie » / « Performance » dans `conventions-{ux,dev,qa,architect}`
- **Implémenter :** règles **mesurables** (cible tactile, `scrollWidth`, un aller-retour base par méthode, pas de
  requête en boucle, délai sur appel externe, volumes à 3 ans) ; partie commune / partie projet.
- **Acceptation :** chaque règle vérifiable par une mesure ou un test.

#### T1.7 - Garde-fous, projection Copilot, init/update-harness
- **Agent :** 🔵 DEVon
- **Fichier(s) :** `.claude/hooks/role-boundaries.conf` (`UXia`, `VIGIe`, `METis` : `deny *` (champ `name` ASCII `METis`, affichage 🟤 MÉTis)), `scripts/copilot-mapping.psd1`
  (`haiku` → identifiant Copilot à vérifier sur Copilot CLI 1.0.128 ; tools des 3 agents), `scripts/check-harness.ps1`
  (lecture seule des 3 agents), `.claude/skills/{init,update}-harness/SKILL.md` (3 nouvelles conventions, guides),
  `.claude/settings.template.json` si besoin
- **Acceptation :** synchro + `check-harness` verts ; aucun `.github/` édité à la main.

### Phase 2 — Tests — ✅ Livrée
**Rapport :** [PHASE_2](https://github.com/vzwingma/PRisMe/blob/e65789a2c5bf25bb6bd005709f51bf01cc59b8bb/docs/plans/010_reports/PHASE_2_COMPLETION_REPORT.md) — guard 67/67, compatibility 80/80 ; éval S7/S8 non exécutable dans le conteneur
**Critères de réussite :**
- ✅ `scripts/tests/guard.tests.sh`, `sync.tests.ps1`, `dist.tests.ps1` verts
- ✅ Chaque nouveau garde-fou prouvé en réintroduisant le défaut

#### T2.1 - Tester les frontières des 3 agents
- **Agent :** 🟢 QALvin · **Fichier(s) :** `scripts/tests/guard.tests.sh`
- **Couvrir :** écriture refusée pour UXia, VIGIe, MÉTis (code, doc, plan) ; Bash de lecture autorisé.

#### T2.2 - Tester la projection Copilot et `check-harness`
- **Agent :** 🟢 QALvin · **Fichier(s) :** `scripts/tests/sync.tests.ps1`, `compatibility.tests.ps1`
- **Couvrir :** `haiku` mappé ; 3 agents sans `edit` ; `check-harness` échoue si un agent de revue reçoit `edit`.

#### T2.3 - Mettre à jour les scénarios d'évaluation
- **Agent :** 🟢 QALvin · **Fichier(s) :** `scripts/tests/eval-scenarios.ps1`, `eval-copilot-scenarios.ps1`
- **Couvrir :** 8 agents et leurs modèles ; scénario « correctif » : MAINa délègue d'abord à QALvin.

### Phase 3 — Documentation et release — ✅ Livrée
**Rapport :** [PHASE_3](https://github.com/vzwingma/PRisMe/blob/e65789a2c5bf25bb6bd005709f51bf01cc59b8bb/docs/plans/010_reports/PHASE_3_COMPLETION_REPORT.md) — check-harness 0 erreur ; T3.4 : 2 guides candidats (API, évolution des données)

#### T3.1 - Mettre à jour la vue transverse
- **Agent :** 🟣 DOCly · **Fichier(s) :** `.claude/CLAUDE.md`, `.claude/CLAUDE.template.md`, `.claude/agents/README.md`,
  `.claude/README.md`, `README.md`, `QUICK_START_CLAUDE.md`, `docs/ARCHITECTURE.md`
- **Acceptation :** 8 agents, workflow avec revues et correctif, cohérent partout.

#### T3.2 - CHANGELOG, ADR 009 `Acceptée`, index des plans
- **Agent :** 🟣 DOCly · **Fichier(s) :** `.claude/CHANGELOG.md`, `docs/adr/009-*.md`, `docs/plans/README.md`

#### T3.3 - Synchro finale et release `v1.0.0`
- **Agent :** ⚫ MAINa (preuves) / 👤 (release) · `sync-claude-to-github.ps1`, `check-harness.ps1`, tag `v1.0.0`

#### T3.4 - Analyser l'opportunité d'autres guides (demande 👤)
- **Agent :** 🟠 ARCos · **Livrable :** liste de guides candidats (ex. accessibilité, API, observabilité, données),
  chacun avec critère mesurable et agent lecteur, ou « aucun » motivé → nouvelle issue si retenu.

---

## 📊 Résumé par Agent

| Agent | Tâches | Livrable |
|---|---|---|
| 🔵 DEVon | T1.1 – T1.7 | 3 agents, 6 conventions/commandes, 2-4 skills, workflow, garde-fous |
| 🟢 QALvin | T2.1 – T2.3 | Tests hook, synchro, scénarios |
| 🟣 DOCly | T3.1 – T3.2 | Doc transverse, CHANGELOG, ADR acceptée |
| 🟠 ARCos | T3.4 | Analyse guides complémentaires |

---

## 📍 Dépendances entre Phases

```
Gate #0 (G1, G2, G3) → Gate #1
    ↓
Phase 1 (harnais)  → Gate #2   (T1.1/T1.2/T1.5 parallélisables ; T1.3/T1.4 après ; T1.7 en dernier)
    ↓
Phase 2 (tests)    → Gate #3
    ↓
Phase 3 (docs)     → Gate #4 → release v1.0.0 → T3.4
```

---

## ✅ Critères de Succès Globaux

1. 8 agents `.claude/` projetés en `.github/`, `check-harness.ps1` : 0 erreur
2. UXia, VIGIe, MÉTis : écriture dans le dépôt refusée par le hook (test)
3. MAINa : correctif = test rouge QALvin avant DEVon ; revues sur critère
4. 0 mention .NET / Blazor / projet du fork dans `.claude/`
5. Modèles : MAINa `sonnet`, ARCos `opus`, DOCly `haiku`, autres `sonnet` (Claude et Copilot)
6. Release `v1.0.0` installable `prisme@vzwingma` (Claude Code et Copilot CLI)

---

## 🚦 Journal des gates

| Gate | Date | Objet | Décision 👤 | Notes |
|---|---|---|---|---|
| #0 | 2026-12-18 | Périmètre du fork | ✅ GO partiel | Points 1-5, 8 retenus ; 2c, 2d, 6, 7, 9 écartés ; G1 = skills optionnels |
| #0 bis | 2026-12-18 | G2, G3 | ✅ GO | Guides rédigés depuis le résumé ; journal optionnel par projet |
| #1 | 2026-12-18 | Validation plan + ADR 009 | ✅ GO | ADR 009 `Acceptée` |
| #2 | 2026-12-18 | Validation code phase 1 | 🔁 AJUSTER | DOCly côté Copilot : Haiku 5.5 (`claude-haiku-5.5`) |
| #2 bis | 2026-12-18 | Validation code phase 1 corrigée | ✅ GO | check-harness 0 erreur, synchro 39/39 |
| #3 | 2026-12-18 | Validation tests phase 2 | ✅ GO | guard 67/67, compatibility 80/80 ; S7/S8 à lancer sur poste authentifié |
| #4 | 2026-12-18 | Validation doc + clôture | ✅ GO | Plan archivé, rapports retirés ; release v1.0.0 par 👤 |

---

## 🧾 Bilan

- **Livré** : 8 agents (🟡 UXia, 🔴 VIGIe, 🟤 MÉTis en lecture seule, consultées sur critère) ; « test d'abord » pour
  un bug ; skills `format-externe`, `versions-et-nouveautes`, `ergonomie`, `performance` ; conventions
  `conventions-{ux,securite,metier}` ; commandes `/uxia`, `/vigie`, `/metis` ; MAINa `sonnet`, DOCly `haiku`
  (Copilot `claude-haiku-5.5`, choix 👤 au Gate #2).
- **Garde-fous vérifiés** : `role-boundaries.conf` `deny *` pour les 3 agents (7 cas de test échouent si la règle est
  retirée) ; `check-harness` refuse `edit` / `agent` à un agent de revue.
- **Limites ouvertes** :
  - le hook ne couvre que `Edit` / `Write` / `NotebookEdit` : une écriture par `Bash` d'un agent de revue n'est pas bloquée ;
  - scénarios S7 / S8 (`eval-scenarios.ps1`) et éval Copilot (8 agents) non exécutés : Claude Code non authentifié
    dans le conteneur, à lancer sur un poste ;
  - guides `ergonomie` / `performance` rédigés depuis le résumé du fork (fichiers d'origine non fournis).
- **Suites possibles** (T3.4, ARCos) : guides « contrats d'API » et « évolution des données » ; observabilité plus tard.
- **Écart au plan** : compteurs, CHANGELOG et table d'agents mis à jour dès la phase 1 (contrôlés par `check-harness`).

---

## Annexe A — Parcours court du fork (non repris, pour mémoire)

- **Déclenchement** : sur demande explicite (`/maina-court <besoin>`), jamais choisi par MAINa.
- **Éligibilité** (toutes requises) : 👤 la dit petite ; une seule phase ; quelques fichiers d'une même zone ; pas
  de migration de schéma, de nouveau service externe, de changement d'authentification/rôles/secrets ; pas d'ADR
  nouveau.
- **3 gates au lieu de 5** : A = solution + plan ; B = code + tests + rapports de revue ; C = doc + clôture (une PR).
- **Économie réelle** : dans la version Claude du fork, MAINa code, teste et documente **lui-même** (pas de
  sous-agent DEVon/QALvin/DOCly) ; ARCos seulement s'il existe ≥ 2 options.
- **Invariants** : revues UXia/VIGIe/MÉTis jamais sautées ; « test d'abord » maintenu.
- **Bascule** : critère perdu en route → arrêt, reprise en parcours complet au gate en cours.
- **Pourquoi non** : contredit la séparation des rôles et les frontières du hook (MAINa n'écrit que plans/ADR), et
  `/devon`, `/qalvin` couvrent déjà le travail ciblé hors workflow.
