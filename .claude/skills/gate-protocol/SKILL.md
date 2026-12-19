---
name: gate-protocol
description: "Protocole des gates humains #0→#4 du workflow strict : livrable et preuves exigés par gate (rapports des revues UXia / VIGIe / MÉTis, test rouge puis vert d'un correctif), revue automatique avant Gate #2, question GO / AJUSTER / STOP, consignation dans le journal des gates, cycle de vie de l'ADR. Préchargé par ⚫ MAINa."
user-invocable: false
---

# Skill : Protocole de gate

> Un gate est un **arrêt obligatoire** : ⚫ MAINa présente le livrable et ses preuves au 👤, obtient une
> décision explicite, la consigne, et n'avance que sur `GO`. Aucun gate n'est sauté, fusionné ou présumé.

---

## Déroulé (chaque gate)

1. **Collecter** le livrable et le **bloc `handoff`** de l'agent (skill `plan-phase-execution`).
2. **Contrôler les preuves** exigées (table ci-dessous). Preuve manquante ou `status: blocked` non expliqué →
   relancer l'agent **avant** de solliciter le 👤 (pas de gate sur un livrable incomplet).
3. **Présenter** au 👤 en ≤ 15 lignes : livrable (chemins), preuves (commandes + résultats), écarts au plan,
   risques, questions `❓` remontées par les agents.
4. **Demander la décision** :
<!-- claude-only -->
   outil `AskUserQuestion` — question « Gate #N — <objet> : décision ? », options :
   `GO` (passer à <étape suivante>), `AJUSTER` (préciser les retours), `STOP` (arrêter l'initiative).
   Les questions `❓` des agents vont dans le même appel (≤ 4 questions).
<!-- /claude-only -->
<!-- copilot-only
   demander explicitement « Gate #N — <objet> : GO / AJUSTER / STOP ? » et attendre la réponse 👤.
-->
5. **Consigner** une ligne dans la section « 🚦 Journal des gates » du plan (date, objet, décision, notes).
6. **Agir** :
   - `GO` → phase suivante (relais prévu dans le handoff) ;
   - `AJUSTER` → relancer le **même** agent avec les retours<!-- claude-only --> (`SendMessage` si l'agent est encore joignable, sinon nouvel appel `Agent` avec résumé)<!-- /claude-only -->, puis refaire le gate ;
   - `STOP` → statut du plan `❌ Bloqué` (raison en notes), index `docs/plans/README.md` mis à jour, ADR en `Rejetée`.

---

## Preuves exigées par gate

| Gate | Livrable | Preuves exigées avant de solliciter le 👤 |
|---|---|---|
| **#0** — choix solution | Analyse 🟠 ARCos (+ 🟡 UXia, 🟤 MÉTis si critère) | ≥ 2 options comparées (avantages / inconvénients / risques / effort), recommandation motivée ; parcours UXia et exemples chiffrés MÉTis si consultées |
| **#1** — validation plan | Plan d'Action + ADR (si décision majeure) | Chemins créés : plan, `<NO>_reports/`, index mis à jour ; ADR en statut `Proposée` |
| **#2** — validation code | Code 🔵 DEVon | Handoff : fichiers modifiés, build + lint + tests existants **verts** (commandes + résultats) ; `git diff --stat` de la phase ; **revue automatique** (ci-dessous) ; rapports 🟡 UXia / 🔴 VIGIe si critère, 0 bloquant ouvert ; correctif : test **rouge puis vert** (sorties) |
| **#3** — validation tests | Tests 🟢 QALvin | Tests créés/modifiés, résultats, couverture vs seuil (`conventions-qa`<!-- copilot-only , défaut ≥ 80 % -->), preuve de détection de régression ; rapport 🟤 MÉTis si critère (exemples couverts, 0 bloquant) |
| **#4** — clôture | Docs 🟣 DOCly | Fichiers de doc modifiés, liens vérifiés, ADR `Acceptée`, statut du plan et index à jour ; plan autosuffisant (ci-dessous) ; livraison `feat` / `fix` : version + CHANGELOG (+ journal si activé) cohérents, texte des entrées utilisateurs validé par 👤 (skill `versions-et-nouveautes`) |

**Prouver en réintroduisant le défaut** : un correctif ou un garde-fou (test, contrôle, hook) n'est prouvé que si
le réintroduire fait échouer la vérification (puis le code est restauré). Preuve absente → `AJUSTER`.

---

## Archivage à la clôture (Gate #4 `GO`)

Plan complété = plan seul suffit comme contexte ; rapports de phase plus utiles. ⚫ MAINa, après `GO` :

1. **Plan autosuffisant** : chaque phase garde une ligne « Rapport — résultat, écarts » ; journal des gates complet ;
   savoir encore utile des rapports (contrat, décision, limite ouverte) repris dans une section `## 🧾 Bilan`.
   Preuves brutes (sorties de commandes, blocs `handoff`) non reprises.
2. **Liens** : tout lien vers `<NO>_reports/` (plan, ADR, docs) remplacé par un permalien git vers le dernier commit
   qui les contient (`…/blob/<sha>/docs/plans/<NO>_reports/…`).
3. **Déplacer** : `git mv docs/plans/<NO>_<slug>.plan.md docs/plans/archive/` ; liens relatifs du plan
   (`../` → `../../`) et index `docs/plans/README.md` corrigés.
4. **Retirer les rapports** : `git rm -r docs/plans/<NO>_reports/` — seule exception à la règle « jamais
   supprimer », couverte par le `GO` du Gate #4 qui l'annonce ; `git rm` reste soumis à confirmation 👤
   (réversible par l'historique git). Refus ou blocage → 👤 l'exécute. <!-- copilot-only Sous Copilot, le garde-fou
   refuse toujours `git rm` (motif `rm`) : donner la commande à 👤, qui la lance lui-même. -->

---

## Revue automatique avant Gate #2

<!-- claude-only -->
1. Invoquer le skill `code-review` (niveau `medium`) sur le diff de la phase, puis `security-review`
   (skills intégrés à Claude Code, s'ils sont disponibles ; sinon le signaler au gate).
2. Joindre au gate une synthèse : findings **bloquants** (bug, faille) / **non bloquants** (qualité).
3. Finding bloquant → recommander `AJUSTER` (DEVon corrige) ; ne pas le masquer.
<!-- /claude-only -->

Contrôle du diff (skill `principes-codage`) : chaque fichier ou bloc modifié se rattache à une tâche de la phase.
Reformatage, refactorisation voisine ou fonctionnalité non demandée → finding non bloquant, à retirer si 👤 le demande.

Outils d'analyse, s'ils sont présents : analyse Archify relancée sur la branche (nouvelle violation de couche ou
nouveau cycle vs la référence des conventions = finding bloquant sauf justification) et `graphify explain` sur les
classes modifiées (appelants non couverts = finding) ; skills `archify-usage` et `graphify-usage`.
<!-- copilot-only
Lancer une revue de code Copilot sur le diff de la phase si disponible et joindre la synthèse (findings bloquants / non bloquants).
-->

---

## Cycle de vie de l'ADR

| Moment | Statut | Qui |
|---|---|---|
| Après Gate #0 (décision majeure) | Rédigé en `Proposée` | 🟠 ARCos prépare, 🟣 DOCly écrit (skill `adr-writing`) |
| Gate #1 `GO` | `Acceptée` | ⚫ MAINa met à jour le statut |
| `STOP` | `Rejetée` | ⚫ MAINa |
| Décision remplacée plus tard | `Remplacée par ADR-NNN` | 🟣 DOCly |

---

## Ligne de journal

```markdown
| #2 | 2026-10-12 | Validation code phase 1 | ✅ GO | build/lint/tests ✅ ; code-review : 0 bloquant, 2 mineurs (suivis T2.4) |
```

Décisions : `✅ GO` · `🔁 AJUSTER` (+ retours résumés) · `⛔ STOP` (+ raison).
