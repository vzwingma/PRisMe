---
name: conventions-securite
description: "Conventions sécurité et confidentialité du projet [NOM_DU_PROJET] pour 🔴 VIGIe : isolation des données, autorisations, données privées, secrets, services externes, décisions déjà prises, vérification locale. Prioritaire sur le générique."
user-invocable: false
---

# Conventions projet — [NOM_DU_PROJET] (sécurité et confidentialité)

> **Template** — placeholders `[...]` à remplir via skill `init-harness`. Tant qu'un placeholder subsiste,
> appliquer le comportement générique de l'agent pour la valeur concernée.

## Isolation et autorisations

- Propriétaire des données : [UNITÉ, ex. utilisateur, compte, foyer] — identifiant passé explicitement à
  [COUCHE, ex. chaque méthode d'accès aux données]
- Mécanisme d'autorisation : [MÉCANISME, ex. politique par défaut « connexion exigée », rôles vérifiés côté serveur]
- Routes anonymes volontaires : [LISTE]

## Données privées

- Données personnelles ou privées du domaine : [LISTE] — jamais réelles dans le dépôt

## Secrets

- Emplacement et chiffrement : [STOCKAGE, ex. coffre, variables d'environnement, paramètres d'application]
- Secrets attendus : [CLÉS_D_API, JETONS] — jamais dans le dépôt ni renvoyés au client

## Services externes et valeurs externes

- Services externes (lecture / **écriture**) : [LISTE]
- Valeurs externes stockées et leurs bornes : [CHAMPS, LONGUEURS] (skill `format-externe`)
- Audit des dépendances : [COMMANDE, ex. audit du gestionnaire de paquets]

## Évolution des données

> Complète le skill `evolution-donnees` § 5. Section à retirer si le projet ne stocke rien.

- Données privées concernées par une migration et protection des copies temporaires : [RÈGLE]

## Décisions déjà prises (ne pas rouvrir sans élément nouveau)

[DÉCISIONS ou « aucune »]

## Vérifier en local

[PROCÉDURE, ex. application lancée avec deux comptes fictifs ; tenter d'atteindre les données de l'autre par leur identifiant]
