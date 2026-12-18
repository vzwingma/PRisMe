---
name: conventions-ux
description: "Conventions expérience utilisateur du projet [NOM_DU_PROJET] pour 🟡 UXia : lancement de l'application, largeurs et thèmes de revue, comptes de test, écarts d'ergonomie connus, parcours à toujours relire. Prioritaire sur le générique."
user-invocable: false
---

# Conventions projet — [NOM_DU_PROJET] (expérience utilisateur)

> **Template** — placeholders `[...]` à remplir via skill `init-harness`. Tant qu'un placeholder subsiste,
> appliquer le comportement générique de l'agent pour la valeur concernée.
> Projet sans interface utilisateur → section « Sans objet » remplie, reste du fichier ignoré.

## Lancer l'application

```bash
[COMMANDE_LANCEMENT]        # ex. démarrage local, base de données de développement
```

- URL locale : `[URL_LOCALE]`
- Comptes et données de test : [COMPTES_FICTIFS, ex. compte administrateur semé] — données fictives uniquement
- Services externes : [FAUX_SERVICES, ex. bouchons] — jamais d'écriture chez un tiers réel

## Conditions de revue

- **Largeurs** : [LARGEURS, défaut 1440 px et 390 px]
- **Thèmes** : [THÈMES, ex. clair et sombre]
- **Appareil prioritaire** : [téléphone d'abord | ordinateur d'abord]
- **Outil de capture et de mesure** : [OUTIL, ex. Playwright, navigateur intégré]

## Ergonomie propre au projet

> Complète le skill `ergonomie` (règles communes). Un constat cite la règle qu'il applique.

- Composants et jetons de design : [COMPOSANTS, JETONS_COULEURS]
- **Écarts connus** (à ne pas resignaler, sauf aggravation) : [ÉCARTS]
- Parcours principaux à toujours relire : [PARCOURS]

## Sans objet

[Remplir si le projet n'a pas d'interface : UXia n'est jamais consultée.]
