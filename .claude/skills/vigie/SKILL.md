---
name: vigie
description: "Lance 🔴 VIGIe (sécurité et confidentialité, lecture seule) en sous-agent (outil `Agent`) sur la demande passée en argument, hors workflow. Usage : /vigie <une zone, un diff ou un changement à auditer>."
argument-hint: "<une zone, un diff ou un changement à auditer>"
disable-model-invocation: true
---

Lancer le sous-agent **VIGIe** avec l'outil `Agent` : `subagent_type` = `VIGIe`, ou `prisme:VIGIe` quand le
harnais est chargé comme plugin (prendre le nom listé par l'outil). Ne pas traiter la demande soi-même : lui
transmettre la demande ci-dessous telle quelle avec les consignes, puis restituer sa réponse à 👤 sans la réécrire.

Demande transmise par 👤 via `/vigie` :

$ARGUMENTS

- Ignorer un éventuel `:` initial dans la demande.
- Demande vide → ne pas lancer le sous-agent, répondre uniquement : « Quelle zone ou quel changement auditer ? »
- Attendu : constats classés avec fichier:ligne et scénario, points de contrôle vérifiés ; jamais de secret affiché.
- Questions ou blocages → section finale `❓ Questions pour 👤`.
