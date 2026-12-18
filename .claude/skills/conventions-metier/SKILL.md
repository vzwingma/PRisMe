---
name: conventions-metier
description: "Conventions règles métier du projet [NOM_DU_PROJET] pour 🟤 MÉTis : sources des règles, expert humain, unités, précisions et arrondis, décisions en statu quo, vérification d'un résultat. Prioritaire sur le générique."
user-invocable: false
---

# Conventions projet — [NOM_DU_PROJET] (règles métier)

> **Template** — placeholders `[...]` à remplir via skill `init-harness`. Tant qu'un placeholder subsiste,
> seules sources valables : `CLAUDE.md` du projet, `docs/` et ADR.

## Sources des règles (seules sources valables)

- [DOCUMENTS, ex. section « Règles métier » de CLAUDE.md, docs fonctionnels, ADR du domaine, référentiels externes]

## Expert humain

- Qui tranche une règle absente des sources : [PERSONNE_OU_RÔLE]

## Calculs et précisions

- Unités, précisions et arrondis : [EX. montants au centime, durées à la minute]
- Donnée manquante : [EX. « non disponible » plutôt que 0]
- Date du jour, fuseau, constantes de test : [MÉCANISME]

## Décisions en statu quo et points ouverts

[EMPLACEMENT ou LISTE]

## Vérifier un résultat

Refaire le calcul de l'exemple à la main ou par un script jetable hors dépôt, et le comparer à l'assertion du test.
