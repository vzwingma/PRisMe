---
name: vigie
description: "Active 🔴 VIGIe (sécurité et confidentialité, lecture seule) sur la demande de l'utilisateur. Déclenché par `/vigie` ou `/vigie : [prompt]`."
---

# Skill : Activation VIGIe

1. Extraire `[prompt]` : texte après `:` (ou après le nom du skill). Vide → demander : « Quelle zone ou quel changement auditer ? »
2. Invoquer l'agent **VIGIe** avec ce prompt tel quel, sans reformulation.
3. Ne pas faire le travail soi-même.
4. Relayer le rapport à l'utilisateur. Attendu : constats classés avec fichier:ligne et scénario, points de contrôle vérifiés ; jamais de secret affiché.

Référence rôle complet : [`.github/agents/Vigie.agent.md`](../../agents/Vigie.agent.md)
