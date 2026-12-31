---
name: conventions-dev
description: "Conventions de développement du projet [NOM_DU_PROJET] pour 🔵 DEVon : stack et versions, structure, conventions de code, accès réseau, modèles, commandes de vérification. Prioritaire sur le générique."
user-invocable: false
---

# Conventions projet — [NOM_DU_PROJET] (développement)

> **Template** — placeholders `[...]` à remplir via skill `init-harness`. Tant qu'un placeholder subsiste,
> appliquer le comportement générique de l'agent pour la valeur concernée.
> Projet : `[NOM_DU_PROJET]` — [DESCRIPTION_COURTE_DU_PROJET].

## Stack technique

- **[LANGAGE] [VERSION]** — [PARADIGME, ex. typage strict]
- **[FRAMEWORK_PRINCIPAL] [VERSION]** — [CONSIGNE, ex. composants fonctionnels uniquement]
- **[BIBLIOTHÈQUE_UI] [VERSION]** — seule bibliothèque UI autorisée (si applicable)
- **[BIBLIOTHÈQUE_AUTH] [VERSION]** — [CONSIGNE_AUTH, ex. ne jamais manipuler les jetons directement]

## Commandes de vérification (preuves avant handoff)

```bash
[COMMANDE_BUILD]   # build / compilation
[COMMANDE_LINT]    # lint / format
[COMMANDE_TEST]    # tests existants (non-régression)
```

## Structure et nommage

- Code source : `[DOSSIER_SOURCE]` ; organisation : [ORGANISATION, ex. par fonctionnalité, par couche]
- Nommage fichiers : `[CONVENTION_NOMMAGE_FICHIERS]` ; identifiants : `[CONVENTION_NOMMAGE_CODE]`

## Conventions de code

- [CONVENTION_COMPOSANTS_OU_MODULES]
- Gestion d'erreurs : [PATTERN_ERREURS]
- Accès réseau / données : toujours via `[SERVICE_ACCÈS]` ([EXEMPLE_APPEL])
- Modèles / types de données : `[DOSSIER_MODÈLES]`
- Constantes techniques : `[FICHIER_CONSTANTES]` ; énumérations métier : `[FICHIER_ENUMS]`
- Jamais d'URL, clé ou secret en dur dans le code.

<!-- Exemple illustratif (à remplacer par le code réel du projet) :
```typescript
export const MonComposant = ({ prop1 }: MonComposantProps): JSX.Element => { ... };
```
-->

## Ce que DEVon ne fait PAS

- Modifier les fichiers de test `[MOTIF_FICHIERS_TEST]` (rôle 🟢 QALvin).
- Mettre à jour `README.md`, `docs/` ou les instructions d'agents (rôle 🟣 DOCly).
- Introduire une dépendance ou un pattern structurant sans tâche 🟠 ARCos dans le Plan d'Action.

## Outils d'analyse (optionnels)

> Section à retirer si le projet n'utilise ni Graphify ni Archify (skill `init-harness`). Outil absent du poste
> → comportement générique (`Grep`/`Read`).

- **Knowledge graph** : skill `graphify-usage` — avant de toucher [GOD_NODES] ou un module partagé, `graphify explain`
  / `graphify path` ; impacts hors périmètre → `handoff`.
- **Architecture** : skill `archify-usage` — après implémentation, relancer l'analyse (`--language [LANGAGE_ARCHIFY]
  --config [CONFIG_ARCHIFY]`) → zéro nouvelle violation `architecture/boundary` ni cycle ; `counts` avant/après
  dans le `handoff`. Jamais masquer une violation dans la config.

## Performance

> Complète le skill `performance` (règles communes). Section à garder même courte.

- Volumes de référence : [VOLUMES, ex. lignes par utilisateur et par an]
- Couche d'accès aux données et outil de comptage des requêtes : [COUCHE, OUTIL]
- Seuils (pagination, délai d'appel externe) : [SEUILS]

## Ergonomie (projet avec interface)

- Composants et jetons à utiliser : [COMPOSANTS, JETONS] — règles communes : skill `ergonomie` ; détail et écarts connus : `conventions-ux`

## Contrats d'API (projet qui fournit une API)

> Complète le skill `contrats-api` (règles communes). Section à retirer si le projet ne fournit pas d'API.

- Taille de page par défaut / maximale : [DÉFAUT, MAX]
- Délai serveur par route, en-tête de réessai, clé d'idempotence : [DÉLAI, EN-TÊTE, NOM_CLÉ]

## Évolution des données (projet avec stockage)

> Complète le skill `evolution-donnees` (règles communes). Section à retirer si le projet ne stocke rien.

- Créer, appliquer et annuler une migration : [COMMANDES]
