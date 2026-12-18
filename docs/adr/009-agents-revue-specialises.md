# ADR 009 — Agents de revue spécialisés UXia, VIGIe, MÉTis consultés sur critère

> **Template** : À partir de `docs/adr/ADR-TEMPLATE.md`.

---

**Date :** 2026-12-18
**Statut :** Acceptée (Gate #1, 2026-12-18 ; plan clos au Gate #4)
**Décideurs :** 👤 Développeur humain
**Plan :** [010](../plans/archive/010_integration-fork-agents-revue.plan.md)

---

## Contexte

Un fork du harnais, utilisé sur plusieurs projets, a constaté trois angles morts du workflow à 5 agents :
- interfaces relues dans le code, jamais dans l'application lancée (défauts vus seulement sur téléphone) ;
- isolation des données, secrets et services tiers sans relecteur dédié ;
- règles de calcul réinterprétées en cours de route : tests verts sur des résultats faux.

Il y a répondu par trois agents de revue (🟡 UXia, 🔴 VIGIe, 🟤 MÉTis) et par un correctif « test d'abord ».
PRisMe est `.claude/`-first (ADR 003) avec conventions par rôle en skills `conventions-<rôle>` et frontières
d'écriture par hook ; le fork est `.github/`-first avec `instructions/roles/*.md`.

---

## Décision

**Nous avons décidé d'**ajouter à PRisMe trois agents de revue **en lecture seule sur le dépôt**, consultés par
⚫ MAINa **uniquement quand leur critère est rempli** (écran ; accès/données privées/secrets/tiers ; règle métier
documentée), chacun avec son skill `conventions-<rôle>`, et d'imposer pour un correctif un test qui reproduit le
bug écrit par 🟢 QALvin **avant** 🔵 DEVon.

---

## Alternatives Considérées

### Option 1 : Agents dédiés consultés sur critère ✅ Retenue

- **Avantages** : relecteur spécialisé avec méthode et livrable propres ; coût nul quand le sujet n'est pas touché ;
  rapports joints aux gates existants (pas de gate supplémentaire).
- **Inconvénients** : 8 agents à maintenir et projeter ; critères de consultation à tenir dans MAINa.

### Option 2 : Étendre ARCos et QALvin (sections UX, sécurité, métier)

- **Avantages** : pas de nouvel agent.
- **Inconvénients** : ARCos est en lecture seule sans exécution (pas de revue d'application lancée) ; QALvin
  relirait son propre travail (MÉTis vérifie justement les tests de QALvin).
- **Raison du rejet** : perd l'indépendance du relecteur.

### Option 3 : Checklists dans `gate-protocol` vérifiées par MAINa

- **Avantages** : minimal.
- **Inconvénients** : MAINa (orchestrateur, modèle `sonnet`) ferait des revues d'expert ; pas de livrable traçable.
- **Raison du rejet** : retombe dans la situation constatée par le fork.

---

## Conséquences

### Positives
- Revues UX, sécurité et métier traçables (constats classés, preuve, bloc `handoff`) aux Gates #2 et #3.
- Correctifs prouvés : test rouge sur le code actuel, puis vert sans modification du test.

### Négatives / Compromis
- 3 agents, 3 conventions, 3 commandes de plus ; release `v1.0.0`.
- UXia a besoin d'exécuter l'application (`Bash`) : lecture seule garantie par le hook (`deny *`), pas par les outils.

### Non repris du fork
- Parcours court (3 gates), récit par thème, couche Claude enveloppant `.github/`, synchro entre dépôts,
  adaptations propres à .NET.
