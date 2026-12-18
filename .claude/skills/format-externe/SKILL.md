---
name: format-externe
description: "Procédure pour tout format venu de l'extérieur (réponse d'API tierce, fichier importé, syntaxe attendue par un autre outil ou appareil, page web lue) : capturer une réponse réelle avant de coder, écrire les tests depuis la capture, borner les valeurs stockées, noter tout pari. Appliquée par 🟠 ARCos et 🔵 DEVon, vérifiée par 🟢 QALvin et 🔴 VIGIe."
user-invocable: false
---

# Skill : Format externe — jamais deviné

> Un format qu'on ne contrôle pas ne se valide pas par des tests écrits de tête : syntaxe devinée → résultats
> faux sur l'appareil final ; erreur d'API renvoyée en HTTP 200 ; statut mal compris → doublons ; identifiant plus
> long que la colonne → erreur invisible en local ; référence réécrite par le tiers → rapprochement cassé.

## Quand l'appliquer

Dès qu'un changement lit, écrit ou interprète un format qu'on ne contrôle pas : réponse d'une API tierce, fichier
importé (CSV, JSON, relevé…), syntaxe attendue par un autre outil ou appareil, page web lue.

## Procédure

1. **Capturer le réel avant de coder**
   - Appel de lecture réel, diagnostic **sans stockage** prévu par le projet, ou fichier réel fourni par le 👤.
   - Jamais d'écriture réelle chez un tiers pour « voir le format » sans accord explicite et immédiat du 👤.
   - Capture **anonymisée** avant d'entrer dans le dépôt (montants, noms, identifiants, libellés réels remplacés).
2. **Noter ce qui est observé, pas supposé**
   - Champs présents, absents, vides ; types réels (nombre en chaîne ? signe à part ?) ; valeurs sentinelles ;
     statuts et leur sens constaté ; codes d'erreur et où ils se trouvent (statut HTTP ou corps).
   - Sources : documentation officielle **et** capture ; en cas d'écart, la capture fait foi, l'écart est noté.
3. **Tests à partir de la capture**
   - Les tests du client ou du lecteur rejouent la réponse capturée (serveur ou client HTTP factice, fichier de test).
   - Un cas par particularité observée (champ absent, sentinelle, erreur dans le corps, statut inhabituel).
4. **Borner ce qui est stocké**
   - Longueur maximale et format vérifiés avant stockage (troncature, empreinte ou refus explicite).
   - La **forme la plus longue observée** testée sur le **vrai schéma** de stockage (pas seulement sur un moteur
     qui ignore les longueurs).
5. **Noter tout pari**
   - Ce qui n'a pas pu être observé (cas rare, limite non mesurée) est écrit comme un pari, dans le plan ou l'ADR,
     avec la façon de le vérifier en conditions réelles (observation, journal, diagnostic).
6. **Prévoir que le format change**
   - Identifiants fournis par le tiers non supposés stables sans preuve ; dédoublonnage et rapprochement robustes à
     un changement de libellé ou de référence ; changement inattendu journalisé plutôt qu'ignoré.

## Qui fait quoi

- **🟠 ARCos** : signale le format externe dans l'analyse, prévoit la capture comme **première tâche** du plan.
- **🔵 DEVon** : capture, note, code et borne ; ne code pas un format qu'il n'a pas vu.
- **🟢 QALvin** : tests rejouant la capture, cas particuliers, forme la plus longue sur le vrai schéma.
- **🔴 VIGIe** : vérifie bornes, anonymisation de la capture, absence d'écriture réelle.
