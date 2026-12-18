---
name: metis
description: "Active 🟤 MÉTis (règles métier, lecture seule) sur la demande de l'utilisateur. Déclenché par `/metis` ou `/metis : [prompt]`."
---

# Skill : Activation METis

1. Extraire `[prompt]` : texte après `:` (ou après le nom du skill). Vide → demander : « Quelle règle, quel calcul ou quel besoin analyser ? »
2. Invoquer l'agent **METis** avec ce prompt tel quel, sans reformulation.
3. Ne pas faire le travail soi-même.
4. Relayer le rapport à l'utilisateur. Attendu : règles citées avec leur source, exemples d'acceptation chiffrés, questions sur ce que les sources ne disent pas.

Référence rôle complet : [`.claude/agents/Metis.agent.md`](../../agents/Metis.agent.md)
