---
name: performance
description: "Règles de performance communes et mesurables : volumes chiffrés au cadrage, listes bornées, accès aux données (un aller-retour par méthode, jamais de requête en boucle, calculs côté stockage), rendu, appels externes avec délai, test de budget de requêtes, mesure avant / après. Lu par 🟠 ARCos, 🔵 DEVon et 🟢 QALvin."
---

# Skill : Performance — règles mesurables

> Pas d'agent dédié : il répondrait le plus souvent « rien à signaler ». Ces règles s'appliquent au cadrage, au
> code et aux tests. Valeurs propres au projet (volumes de référence, budgets, outil de mesure, couche d'accès aux
> données) : `.github/instructions/roles/architect.md` / `.github/instructions/roles/dev.md` / `.github/instructions/roles/qa.md`, § « Performance », prioritaires.

## 1. Volumes chiffrés au cadrage (🟠 ARCos)

- Toute nouvelle donnée stockée : **volume estimé** (lignes par utilisateur et par an, volume à **3 ans**), repris
  dans le plan.
- Toute liste affichée ou renvoyée est **bornée** : pagination, période ou agrégat ; jamais « tout charger ».
- Hypothèse de volume non vérifiable → notée comme pari dans le plan (skill `format-externe`, étape 5).

## 2. Accès aux données (🔵 DEVon)

- **Un seul aller-retour** vers le stockage par méthode d'accès aux données, sauf justification dans le `handoff`.
- **Jamais de requête dans une boucle** (problème N + 1) : charger en une requête, puis assembler.
- Filtrer, trier, agréger **côté stockage**, pas en mémoire après un chargement complet.
- Ne lire que les champs utiles quand le volume le justifie ; index prévu pour tout nouveau filtre fréquent.

## 3. Appels externes

- **Délai maximal** explicite sur tout appel externe (réseau, API tierce), jamais la valeur infinie par défaut.
- Réessais bornés, avec attente croissante ; échec du tiers traité sans bloquer l'écran entier.
- Appels indépendants lancés en parallèle quand la plateforme le permet.

## 4. Rendu

- Pas de recalcul coûteux à chaque rendu : calcul mémorisé ou déplacé côté stockage.
- Listes longues : pagination ou virtualisation au-delà du seuil des conventions.
- Ressources lourdes (images, bibliothèques) chargées à la demande.

## 5. Vérification (🟢 QALvin)

- **Test de budget de requêtes** pour toute nouvelle méthode d'accès aux données : compte des requêtes émises pour
  N éléments, constant quand N grandit. Prouvé **en réintroduisant le défaut** (une requête par ligne → le test
  échoue), puis code restauré.
- « Accélérer la page » → **requêtes et temps mesurés avant / après**, chiffres dans le `handoff`.

## 6. Check-list

| # | Critère | Qui | Preuve |
|---|---|---|---|
| 1 | Volumes à 3 ans chiffrés, listes bornées | ARCos | plan |
| 2 | 1 aller-retour par méthode, 0 requête en boucle | DEVon | diff + `handoff` |
| 3 | Délai sur chaque appel externe | DEVon | diff |
| 4 | Budget de requêtes testé et prouvé | QALvin | test rouge puis vert |
| 5 | Mesure avant / après si objectif de performance | DEVon / QALvin | chiffres |
