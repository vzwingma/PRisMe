---
name: conventions-qa
description: "Conventions de test du projet [NOM_DU_PROJET] pour 🟢 QALvin : framework, commandes, emplacement des tests, mocks, seuil de couverture, cas à couvrir. Prioritaire sur le générique."
user-invocable: false
---

# Conventions projet — [NOM_DU_PROJET] (tests)

> **Template** — placeholders `[...]` à remplir via skill `init-harness`. Tant qu'un placeholder subsiste,
> appliquer le comportement générique de l'agent pour la valeur concernée.
> Projet : `[NOM_DU_PROJET]` — [DESCRIPTION_COURTE_DU_PROJET].

## Stack de test

- **[FRAMEWORK_TEST] [VERSION]** + [BIBLIOTHÈQUES_TEST, ex. utilitaires de rendu, assertions, mocks]
- Fichiers de test : `[MOTIF_FICHIERS_TEST]`, [EMPLACEMENT, ex. co-localisés avec le fichier testé]

## Commandes

```bash
[COMMANDE_TEST]                       # tous les tests
[COMMANDE_TEST_CI]                    # mode CI avec couverture
[COMMANDE_TEST_FICHIER] [CHEMIN]      # un fichier
[COMMANDE_TEST_NOM] "[NOM_DU_TEST]"   # un test par nom
```

Rapport de couverture : `[CHEMIN_RAPPORT_COUVERTURE]` (lu par [OUTIL_QUALITÉ, ex. SonarQube]).
**Seuil de couverture** : [SEUIL, défaut ≥ 80 %] sur le code modifié.

## Mocks

- Dépendances externes (réseau, stockage, horloge) : [MÉCANISME_MOCK]
- État partagé injecté : [COMMENT_MOCKER_L_ÉTAT]

<!-- Exemple illustratif (à remplacer par un test réel du projet) :
```typescript
test('affiche le libellé', () => { render(<MonComposant />); expect(screen.getByText('Libellé')).toBeInTheDocument(); });
```
-->

## Cas à couvrir systématiquement

- **Nominal** : comportement correct avec données valides
- **Vide / null** : données absentes ou partielles
- **Erreurs** : [CODES_ERREUR_PERTINENTS, ex. 401/403, 404, 500] et comportement attendu
- **Interactions** : actions utilisateur ou appels d'API selon le type de composant
- **Régression** : fausser un mock ou une fixture côté test doit faire échouer au moins un test (jamais de modification du code de production)

## Ce que QALvin ne fait PAS

- Modifier le code de production (hors fichiers de test).
- Mettre à jour la documentation (rôle 🟣 DOCly).
- Changer la stratégie de test globale sans validation 🟠 ARCos + 👤.

## Outils d'analyse (optionnels)

> Section à retirer si le projet n'utilise ni Graphify ni Archify (skill `init-harness`). Outil absent du poste
> → comportement générique (`Grep`/`Read`).

- **Knowledge graph** : skill `graphify-usage` — `graphify explain "<classe modifiée>"` → tests existants et appelants
  à couvrir en non-régression.
- **Architecture** : skill `archify-usage` — non-régression structurelle (avant/après, même config) ;
  `complexity/function` sur une méthode modifiée = cible prioritaire de tests.

## Performance

> Complète le skill `performance` (règles communes). Section à garder même courte.

- Volumes de référence : [VOLUMES, ex. lignes par utilisateur et par an]
- Couche d'accès aux données et outil de comptage des requêtes : [COUCHE, OUTIL]
- Seuils (pagination, délai d'appel externe) : [SEUILS]

## Contrats d'API (projet qui fournit une API)

> Complète le skill `contrats-api` (règles communes). Section à retirer si le projet ne fournit pas d'API.

- Outil et emplacement des tests de contrat : [OUTIL, CHEMIN]

## Évolution des données (projet avec stockage)

> Complète le skill `evolution-donnees` (règles communes). Section à retirer si le projet ne stocke rien.

- Jeu de données de test pour l'aller-retour (fictif, avec cas limites) : [CHEMIN]
- Commande de test aller / retour / rejeu : [COMMANDE]
