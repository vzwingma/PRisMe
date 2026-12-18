---
name: metis
description: "Lance 🟤 MÉTis (règles métier, lecture seule) en sous-agent (outil `Agent`) sur la demande passée en argument, hors workflow. Usage : /metis <une règle, un calcul ou un besoin à analyser>."
argument-hint: "<une règle, un calcul ou un besoin à analyser>"
disable-model-invocation: true
---

Lancer le sous-agent **METis** avec l'outil `Agent` : `subagent_type` = `METis`, ou `prisme:METis` quand le
harnais est chargé comme plugin (prendre le nom listé par l'outil). Ne pas traiter la demande soi-même : lui
transmettre la demande ci-dessous telle quelle avec les consignes, puis restituer sa réponse à 👤 sans la réécrire.

Demande transmise par 👤 via `/metis` :

$ARGUMENTS

- Ignorer un éventuel `:` initial dans la demande.
- Demande vide → ne pas lancer le sous-agent, répondre uniquement : « Quelle règle, quel calcul ou quel besoin analyser ? »
- Attendu : règles citées avec leur source, exemples d'acceptation chiffrés, questions sur ce que les sources ne disent pas.
- Questions ou blocages → section finale `❓ Questions pour 👤`.
