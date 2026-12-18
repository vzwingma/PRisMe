---
name: uxia
description: "Lance 🟡 UXia (expérience utilisateur, revue d'écrans dans l'application lancée) en sous-agent (outil `Agent`) sur la demande passée en argument, hors workflow. Usage : /uxia <un écran, une page ou un parcours à relire>."
argument-hint: "<un écran, une page ou un parcours à relire>"
disable-model-invocation: true
---

Lancer le sous-agent **UXia** avec l'outil `Agent` : `subagent_type` = `UXia`, ou `prisme:UXia` quand le
harnais est chargé comme plugin (prendre le nom listé par l'outil). Ne pas traiter la demande soi-même : lui
transmettre la demande ci-dessous telle quelle avec les consignes, puis restituer sa réponse à 👤 sans la réécrire.

Demande transmise par 👤 via `/uxia` :

$ARGUMENTS

- Ignorer un éventuel `:` initial dans la demande.
- Demande vide → ne pas lancer le sous-agent, répondre uniquement : « Quel écran ou parcours relire ? »
- Attendu : constats classés (bloquant / à corriger / suggestion / hors périmètre) avec preuve (capture, mesure, règle).
- Questions ou blocages → section finale `❓ Questions pour 👤`.
