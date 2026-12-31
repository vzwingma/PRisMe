---
name: contrats-api
description: "Règles communes et mesurables pour une API fournie par le projet : forme des erreurs (statut, corps, code stable), pagination et bornes, versionnage et changements cassants, idempotence des écritures, délais et réessais, tests de contrat. Lu par 🟠 ARCos (cadrage), 🔵 DEVon et 🟢 QALvin. Côté consommateur : skill format-externe. Projet sans API : sans objet."
---

# Skill : Contrats d'API — règles mesurables

> Une API fournie est une promesse faite à des appelants qu'on ne voit pas : chaque règle se vérifie par un test de
> contrat ou une preuve écrite. Côté **consommateur** (API d'un tiers) : skill `format-externe`. Valeurs propres au
> projet (format d'erreur, taille de page, schéma de version, délais) : `.github/instructions/roles/architect.md` / `.github/instructions/roles/dev.md` /
> `.github/instructions/roles/qa.md`, § « Contrats d'API », prioritaires.

## 1. Cadrage (🟠 ARCos)

- Toute route nouvelle ou modifiée est listée dans le plan : méthode, chemin, entrée, sortie, erreurs possibles.
- Chaque changement est classé **compatible** ou **cassant** (§ 4). Cassant → décision 👤 au Gate #0, jamais implicite.
- Description du contrat (spécification lisible par machine si le projet en a une) mise à jour **dans le même lot**.

## 2. Forme des erreurs

- **Un seul format d'erreur** pour toute l'API : statut, corps structuré, **code d'erreur stable** (chaîne
  documentée, jamais le seul message), message lisible, identifiant de corrélation si le projet en a.
- Statut cohérent avec la cause : entrée invalide ≠ non authentifié ≠ interdit ≠ absent ≠ conflit ≠ erreur interne.
  **Jamais d'erreur en succès** (statut 2xx avec un corps d'erreur).
- Une erreur interne n'expose ni trace, ni requête, ni chemin, ni secret (revue 🔴 VIGIe sur critère).
- Un code d'erreur publié ne change ni de sens ni de nom : le retirer est un changement cassant.

## 3. Listes, pagination et bornes

- Toute liste renvoyée est **paginée** : taille par défaut et **taille maximale** imposée côté serveur (valeur
  demandée au-delà → plafonnée ou refusée, jamais servie).
- Ordre de tri **stable et déterministe** (clé unique en dernier critère) : pas de doublon ni d'oubli entre pages.
- Toute entrée bornée : longueur des chaînes, taille du corps, nombre d'éléments d'un lot. Dépassement → erreur
  d'entrée invalide (§ 2), pas une erreur interne.

## 4. Versionnage et changements cassants

- **Compatible** : ajout d'une route, d'un champ de sortie, d'un paramètre facultatif, d'un code d'erreur nouveau sur
  un cas nouveau.
- **Cassant** : retrait ou renommage (route, champ, code d'erreur), changement de type ou de sens, champ facultatif
  rendu obligatoire, validation durcie, changement de statut renvoyé.
- Un changement cassant passe par une **nouvelle version** (schéma de version du projet) ; l'ancienne reste servie
  jusqu'à la date de retrait notée dans le plan, et marquée dépréciée.
- Les appelants doivent ignorer les champs inconnus ; l'API n'en dépend jamais pour rester compatible.

## 5. Idempotence des écritures

- Lecture, remplacement et suppression : idempotents (rejouer = même état final).
- Création ou action non idempotente rejouable par un réessai (paiement, envoi, réservation…) : **clé d'idempotence**
  fournie par l'appelant, même clé → même résultat, sans second effet.
- Écritures concurrentes sur une même ressource : contrôle de version (étiquette ou numéro) → conflit explicite,
  jamais d'écrasement silencieux.

## 6. Délais et réessais

- Chaque route a un **délai maximal** côté serveur ; un appel externe interne respecte le skill `performance` § 3.
- Statut et en-tête indiquent si un **réessai** est permis et quand (surcharge, indisponibilité temporaire).
  Erreur d'entrée ou d'autorisation : jamais présentée comme réessayable.
- Seules les écritures idempotentes (§ 5) sont déclarées réessayables.

## 7. Vérification (🟢 QALvin)

- **Test de contrat** pour toute route nouvelle ou modifiée : statut, forme du corps, codes d'erreur, en succès et
  pour chaque erreur du plan (§ 1).
- Bornes testées : taille de page maximale, entrée trop longue, lot trop grand.
- Idempotence testée : même requête (ou même clé) rejouée → même résultat, un seul effet.
- Changement déclaré compatible : les tests de contrat de la version précédente passent **sans modification**.
  Preuve en réintroduisant le défaut (champ retiré → le test échoue), puis code restauré.

## 8. Check-list

| # | Critère | Qui | Preuve |
|---|---|---|---|
| 1 | Routes listées, changement classé compatible / cassant | ARCos | plan |
| 2 | Format d'erreur unique, code stable, pas d'erreur en 2xx | DEVon | diff + test |
| 3 | Listes paginées, taille max imposée, tri stable | DEVon | test de borne |
| 4 | Cassant → nouvelle version + décision 👤 | ARCos / DEVon | gate + diff |
| 5 | Écritures rejouables idempotentes | DEVon / QALvin | test rejoué |
| 6 | Délai serveur, réessai signalé seulement si permis | DEVon | diff |
| 7 | Tests de contrat de la version précédente verts | QALvin | test rouge puis vert |
