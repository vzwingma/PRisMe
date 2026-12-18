---
name: ergonomie
description: "Règles d'ergonomie communes et mesurables pour toute interface utilisateur : téléphone d'abord, navigation, hiérarchie, couleurs et thèmes, textes et états, accessibilité, cohérence entre pages, check-list avant de rendre une IHM. Lu par 🟡 UXia (revue), 🔵 DEVon (avant de rendre une IHM) et 🟢 QALvin. Projet sans interface : sans objet."
user-invocable: false
---

# Skill : Ergonomie — règles mesurables

> Donner aux revues des **critères vérifiables** plutôt que du goût. Chaque règle se vérifie par une mesure dans
> l'application lancée, une capture ou un test. Valeurs et écarts propres au projet (largeurs, thèmes, composants,
> jetons, écarts connus) : `conventions-ux` (§ « Ergonomie propre au projet »), prioritaires sur ce skill.

## Quand l'utiliser

Initiative qui crée ou change un écran : 🟡 UXia à la revue, 🔵 DEVon avant de rendre l'IHM (check-list), 🟢 QALvin
pour les tests d'interface. Projet sans interface → sans objet.

## 1. Téléphone d'abord

- Chaque écran touché vérifié à la largeur téléphone (défaut **390 px**) **et** ordinateur (défaut **1440 px**).
- **Aucun débordement horizontal** : `document.documentElement.scrollWidth <= window.innerWidth` à chaque largeur.
- **Cibles tactiles ≥ 44 × 44 px** ; une cible compte si `document.elementFromPoint` à ± 22 px de son centre renvoie
  l'élément (ou un descendant).
- Aucun contenu utile accessible seulement au survol.

## 2. Navigation

- L'utilisateur sait **où il est** (titre de page, élément de navigation actif) et **comment revenir**.
- Action principale atteignable en **≤ 3 actions** depuis l'accueil, ou justifiée dans le plan.
- Le bouton « précédent » du navigateur ou du téléphone ne fait pas perdre une saisie sans avertissement.

## 3. Hiérarchie

- **Une seule action principale** par écran, visuellement dominante ; actions destructives séparées et confirmées.
- Information la plus utile en haut, visible sans défilement à la largeur téléphone.

## 4. Couleurs et thèmes

- **Contraste ≥ 4,5:1** pour le texte courant, **≥ 3:1** pour le grand texte et les composants (WCAG 2.2 AA),
  dans **chaque thème** du projet.
- Aucune couleur en dur hors des jetons du projet ; l'information n'est jamais portée par la couleur seule.

## 5. Textes et états

- Chaque liste ou zone de données a ses **états vide, chargement et erreur**, explicites.
- Message d'erreur = ce qui s'est passé + ce que l'utilisateur peut faire ; jamais de trace technique.
- Libellés identiques pour la même action dans toutes les pages ; donnée absente affichée comme « non disponible »,
  pas comme 0.

## 6. Accessibilité

- Chaque champ a un libellé associé ; chaque image utile un texte alternatif ; chaque bouton-icône un nom accessible.
- Tout est atteignable et utilisable **au clavier**, focus visible, ordre logique.
- **0 erreur console** pendant le parcours.

## 7. Cohérence entre pages

- Composants, emplacement des actions et filtres partagés (ex. période sélectionnée) conservés d'une page à l'autre.
- Écart à une page voisine = constat, sauf décision du 👤 notée dans les conventions.

## 8. Check-list avant de rendre une IHM

| # | Critère | Mesure |
|---|---|---|
| 1 | Pas de débordement horizontal (téléphone + ordinateur) | `scrollWidth <= innerWidth` |
| 2 | Cibles tactiles ≥ 44 px | `elementFromPoint` ± 22 px |
| 3 | Contraste AA dans chaque thème | outil de contraste / audit |
| 4 | États vide, chargement, erreur présents | capture de chaque état |
| 5 | Libellés et noms accessibles | audit d'accessibilité |
| 6 | Clavier seul : parcours complet | essai manuel |
| 7 | 0 erreur console | journal du navigateur |
| 8 | Cohérence avec les pages voisines | captures comparées |

Résultat rendu `x/8` avec la liste des critères non respectés (rapport UXia ou `handoff` DEVon).
