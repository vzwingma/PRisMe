---
name: conventions-architect
description: "Conventions architecturales du projet [NOM_DU_PROJET] pour 🟠 ARCos : couches, état, accès réseau, routage, bibliothèques autorisées, intégrations externes. Prioritaire sur le générique."
user-invocable: false
---

# Conventions projet — [NOM_DU_PROJET] (architecture)

> **Template** — placeholders `[...]` à remplir via skill `init-harness`. Tant qu'un placeholder subsiste,
> appliquer le comportement générique de l'agent pour la valeur concernée.
> Projet : `[NOM_DU_PROJET]` — [DESCRIPTION_COURTE_DU_PROJET].

## Document d'architecture

Lire `docs/ARCHITECTURE.md` (si présent) : stack, couches, composants clés. Toute proposition doit rester
cohérente avec l'existant. Absent → le signaler et suggérer à 🟣 DOCly de le créer en fin d'initiative.

## Conventions architecturales

- **Couches** : `[COUCHE_PRÉSENTATION]` → `[COUCHE_MÉTIER]` → `[COUCHE_ACCÈS_DONNÉES]` → `[COUCHE_UTILITAIRES]`.
- **État partagé** : uniquement via `[MÉCANISME_ÉTAT_PARTAGÉ]` ; pas de nouveau conteneur d'état global
  sans décision explicite.
- **Accès réseau / données** : toujours via `[SERVICE_ACCÈS]` ; pas d'appel direct depuis la présentation.
- **Routage / points d'entrée** : `[STRATÉGIE_ROUTAGE]`, déclarés dans `[FICHIER_ROUTES]`.
- **Bibliothèques autorisées** : `[BIBLIOTHÈQUES_AUTORISÉES]` ; toute nouvelle dépendance structurante =
  décision d'architecture (ADR).

## Décisions d'architecture (ADR)

- Fichier `docs/adr/NNN-titre-court.md` pour chaque décision majeure : nouveau framework ou dépendance
  structurante, changement de pattern, décision de sécurité, choix de structure.
- ARCos prépare le contenu ; 🟣 DOCly rédige le fichier (skill `adr-writing`).

## Intégrations externes

- [SYSTÈME_EXTERNE, ex. API back-end, service tiers] : contrat (URL, paramètres, codes retour) défini avec
  [RESPONSABLE_CONTRAT].
- Configuration des URLs / clés : `[FICHIER_CONFIGURATION]` et variables d'environnement `[FICHIERS_ENV]`.

## Handoff vers ⚫ MAINa

ARCos ne crée ni tâches ni plan. Il livre : analyse comparative (≥ 2 options) + recommandation, puis
découpage **candidat** (tâches logiques + dépendances + effort) comme entrée du Plan d'Action.

## Outils d'analyse (optionnels)

> Section à retirer si le projet n'utilise ni Graphify ni Archify (skill `init-harness`). Outil absent du poste
> → comportement générique (`Grep`/`Read`).

- **Knowledge graph** : skill `graphify-usage` — `graphify-out/GRAPH_REPORT.md` pour couplage et rayon d'impact.
  God nodes / modules sensibles : [GOD_NODES, ex. classes centrales du domaine].
- **Architecture** : skill `archify-usage` — `module-graph.json` et violations de la dernière analyse sous `.archify/` ;
  chaque option annonce son effet sur les règles de couches. Couches et règles : `[CONFIG_ARCHIFY]`
  ([RÉSUMÉ_RÈGLES_COUCHES, ex. métier ↛ adaptateurs]) ; les modifier = décision 👤 (+ ADR).

## Performance

> Complète le skill `performance` (règles communes). Section à garder même courte.

- Volumes de référence : [VOLUMES, ex. lignes par utilisateur et par an]
- Couche d'accès aux données et outil de comptage des requêtes : [COUCHE, OUTIL]
- Seuils (pagination, délai d'appel externe) : [SEUILS]

## Contrats d'API (projet qui fournit une API)

> Complète le skill `contrats-api` (règles communes). Section à retirer si le projet ne fournit pas d'API.

- Format d'erreur et liste des codes stables : [FORMAT_ERREUR, CHEMIN_DE_LA_LISTE]
- Schéma de version et durée de maintien d'une version dépréciée : [SCHÉMA_VERSION, DURÉE]
- Description du contrat (spécification) : [CHEMIN_SPEC ou « aucune »]

## Évolution des données (projet avec stockage)

> Complète le skill `evolution-donnees` (règles communes). Section à retirer si le projet ne stocke rien.

- Outil de migration et emplacement des migrations : [OUTIL, CHEMIN]
- Seuil de durée au-delà duquel migrer par lots : [SEUIL]
