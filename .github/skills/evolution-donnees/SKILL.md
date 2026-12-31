---
name: evolution-donnees
description: "Règles communes et mesurables pour faire évoluer des données stockées : migration rétrocompatible (déploiement en deux temps), retour arrière testé (aller puis retour), volumes et durée estimés, données existantes reprises, aucune perte sans décision du 👤, données privées. Lu par 🟠 ARCos, 🔵 DEVon, 🟢 QALvin et 🔴 VIGIe. Projet sans stockage : sans objet."
---

# Skill : Évolution des données — règles mesurables

> Une migration touche des données réelles qu'on ne peut pas régénérer : chaque règle se vérifie par un test
> (aller puis retour) ou une preuve écrite dans le plan. Volumes de lecture et accès aux données : skill
> `performance`. Valeurs propres au projet (outil de migration, commandes, seuils de durée, jeu de données de test) :
> `.github/instructions/roles/architect.md` / `.github/instructions/roles/dev.md` / `.github/instructions/roles/qa.md` / `.github/instructions/roles/securite.md`, § « Évolution des
> données », prioritaires.

## 1. Cadrage (🟠 ARCos)

- Tout changement de schéma ou de données stockées est listé dans le plan : quoi, pourquoi, **volume touché**
  (lignes ou documents aujourd'hui, à 3 ans : skill `performance` § 1) et **durée estimée** de la migration.
- Chaque changement est classé : **ajout** (sans risque), **transformation** (données réécrites), **retrait**
  (données supprimées ou perdues).
- **Retrait ou perte possible** → décision 👤 explicite au Gate #0, consignée dans le journal des gates. Jamais
  implicite, jamais « nettoyage » au passage.
- Durée estimée au-delà du seuil des conventions → migration par lots, reprise possible après interruption.

## 2. Rétrocompatibilité : déploiement en deux temps

- Une version de l'application doit fonctionner **avec l'ancien et le nouveau schéma** pendant le déploiement.
- Renommer ou changer le type d'un champ = **étendre puis contracter** :
  1. ajouter le nouveau champ, écrire dans les deux, reprendre les données existantes ;
  2. dans une livraison **suivante**, lire le nouveau seul, puis retirer l'ancien.
- Jamais, dans une même livraison, retirer un champ encore lu par la version en production.
- Champ ajouté obligatoire : valeur par défaut ou reprise d'abord, contrainte ensuite.

## 3. Retour arrière

- Chaque migration a son **retour** (ou une procédure écrite si le retour est impossible, avec décision 👤).
- Retour impossible (donnée détruite) → sauvegarde vérifiée avant l'exécution, citée dans le plan.
- Migration **rejouable** : relancée après un échec partiel, elle termine sans doublon ni erreur.

## 4. Données existantes

- Toute donnée existante est reprise : aucune ligne laissée dans un état que le nouveau code ne sait pas lire.
- Valeur absente, invalide ou hors bornes : règle de reprise écrite (valeur par défaut, rejet journalisé, décision
  👤), jamais une erreur découverte en production.
- Comptage **avant / après** : nombre de lignes, et somme ou empreinte d'un champ clé quand c'est pertinent.

## 5. Données privées (🔴 VIGIe, sur critère)

- Copie, export ou table temporaire de données privées : même protection que la source, retirée après la migration.
- Aucune donnée privée dans les journaux de migration (identifiants techniques seulement).
- Changement d'isolation (propriétaire d'une donnée, partage) : relu par VIGIe avant le Gate #2.

## 6. Vérification (🟢 QALvin)

- **Aller puis retour** testé sur un jeu de données représentatif (cas limites de § 4 inclus) : état final du retour
  identique à l'état initial.
- **Rejeu** testé : migration lancée deux fois → même état, aucune erreur.
- Ancienne version de l'application testée sur le nouveau schéma pendant la phase « étendre » (§ 2).
- Comptage avant / après (§ 4) dans le `handoff`. Preuve en réintroduisant le défaut (reprise retirée → le test
  échoue), puis code restauré.

## 7. Check-list

| # | Critère | Qui | Preuve |
|---|---|---|---|
| 1 | Changements listés, classés, volume et durée estimés | ARCos | plan |
| 2 | Retrait ou perte → décision 👤 consignée | MAINa | journal des gates |
| 3 | Étendre puis contracter, jamais en une livraison | DEVon | diff |
| 4 | Retour écrit (ou sauvegarde vérifiée) | DEVon | diff / plan |
| 5 | Aller-retour et rejeu testés | QALvin | test rouge puis vert |
| 6 | Comptage avant / après | DEVon / QALvin | `handoff` |
| 7 | Données privées protégées, rien dans les journaux | VIGIe | rapport de revue |
