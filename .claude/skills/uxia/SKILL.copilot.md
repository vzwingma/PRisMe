---
name: uxia
description: "Active 🟡 UXia (expérience utilisateur, revue d'écrans dans l'application lancée) sur la demande de l'utilisateur. Déclenché par `/uxia` ou `/uxia : [prompt]`."
---

# Skill : Activation UXia

1. Extraire `[prompt]` : texte après `:` (ou après le nom du skill). Vide → demander : « Quel écran ou parcours relire ? »
2. Invoquer l'agent **UXia** avec ce prompt tel quel, sans reformulation.
3. Ne pas faire le travail soi-même.
4. Relayer le rapport à l'utilisateur. Attendu : constats classés (bloquant / à corriger / suggestion / hors périmètre) avec preuve (capture, mesure, règle).

Référence rôle complet : [`.claude/agents/Uxia.agent.md`](../../agents/Uxia.agent.md)
