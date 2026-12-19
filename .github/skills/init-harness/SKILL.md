---
name: init-harness
description: "Initialise le harnais multi-agents dans un projet (nouveau ou existant) : analyse du code, copilot-instructions.md depuis le template, conventions par rôle, docs/ARCHITECTURE.md. Usage : /init-harness [type de projet ou consignes]."
---

# Initialisation du harnais multi-agents

Consignes de l'utilisateur (optionnel) : $ARGUMENTS

> **Source des modèles** (`<src>` ci-dessous) :
> - **plugin `prisme@vzwingma`** (recommandé) : dossier d'installation du plugin,
>   `~/.copilot/installed-plugins/vzwingma/prisme/` (Windows : `%USERPROFILE%\.copilot\installed-plugins\vzwingma\prisme\`).
>   Agents, skills et garde-fou viennent du plugin : ne **pas** les copier dans le projet ;
> - **copie du dépôt transverse** : racine du projet (`QUICK_START_COPILOT.md`, étape 1), ou chemin d'une copie
>   locale fourni par 👤. Agents (`.github/agents/`), skills (`.github/skills/`) et garde-fou (`.github/hooks/`)
>   sont copiés tels quels : ce skill ne les modifie pas.
>
> Modèles requis dans `<src>` : `.github/PLANS.md`, `.github/copilot-instructions.template.md`,
> `.github/instructions/roles/{orchestrator,architect,dev,qa,doc,ux,securite,metier}.template.md`,
> `docs/ARCHITECTURE.template.md` (dans un clone de vzwingma/prisme : `docs/ARCHITECTURE.copilot.template.md`),
> `docs/adr/ADR-TEMPLATE.md`. Absents → lister les fichiers manquants et s'arrêter.

## 1. Détecter l'état du projet

- **Nouveau** : pas de `.github/copilot-instructions.md` → partir de `<src>/.github/copilot-instructions.template.md`.
- **Existant** : `.github/copilot-instructions.md` présent → **conserver** ses sections projet, ne remplacer que les
  sections génériques (agents, workflow, plans) par celles du template.
- **Ancien format** : fichiers `.github/instructions/<rôle>.instructions.md` présents (8 rôles :
  `{orchestrator,architect,dev,qa,doc,ux,securite,metier}`, ou tout autre `*.instructions.md` propre à un agent) →
  Copilot les charge dans **toutes** les sessions (motif `*.instructions.md`). Reprendre leurs valeurs dans
  `.github/instructions/roles/<rôle>.md` (étape 4), puis signaler à 👤 que ces anciens fichiers peuvent être retirés
  (ne pas les supprimer soi-même — règles absolues).
- **Plans dans `.github/plans/`** (ancien emplacement) → proposer `git mv .github/plans docs/plans` et mettre à jour
  les liens.
- **Garde-fou** : copie du dépôt transverse (hors plugin) et `.github/hooks/guard.json` absent → le signaler (à
  copier depuis le paquet). Plugin : garde-fou fourni par le plugin, rien à vérifier dans le projet.
- **Historique des agents** : `.github/CHANGELOG.md` laissé par une ancienne copie (titre « Agents — Historique des
  versions ») → il n'est plus livré (il reste dans vzwingma/prisme) : le signaler à 👤, qui décide de le garder ou
  de le retirer ; ne pas le supprimer soi-même ni s'en servir comme CHANGELOG du projet.

## 2. Analyser le projet

Identifier, **depuis le code réel** (jamais d'hypothèse) :
- structure (dossiers principaux), langage(s), framework(s), type de projet, plateformes cibles ;
- gestion d'état, couches, patterns architecturaux ;
- conventions observées : nommage, imports, style, gestion d'erreurs, tests ;
- commandes : build, lint, tests (manifestes, Makefile, scripts CI).

Sources utiles : `README.md`, manifestes de dépendances, config lint/format, CI, `CONTRIBUTING.md`,
`docs/` existants.

## 3. Générer `.github/copilot-instructions.md`

1. Copier le template (ou fusionner, cas existant).
2. Remplacer chaque placeholder `[...]` par la valeur observée.
3. Supprimer les sections `[📌 SECTION À COMPLÉTER : …]` une fois remplies.
4. Conserver intactes les sections génériques (agents, workflow, plans d'action).

## 4. Remplir les conventions par rôle

Pour chacun des 8 rôles : copier `<src>/.github/instructions/roles/<rôle>.template.md` en
`.github/instructions/roles/<rôle>.md` (sans `.template`), puis remplir ses placeholders avec les valeurs de
l'étape 2.

| Rôle (fichier) | Agent | Valeurs clés |
|---|---|---|
| `orchestrator` | ⚫ MAINa | commandes de vérification, règles d'orchestration propres au projet |
| `architect` | 🟠 ARCos | couches, état partagé, accès données, routage, bibliothèques autorisées |
| `dev` | 🔵 DEVon | stack + versions, commandes build/lint/test, nommage, patterns |
| `qa` | 🟢 QALvin | framework de test, commandes, mocks, seuil de couverture |
| `doc` | 🟣 DOCly | fichiers de doc, langue, changelog, diagrammes |
| `ux` | 🟡 UXia | lancement de l'app, largeurs, thèmes, comptes de test, écarts d'ergonomie (sans interface → « Sans objet ») |
| `securite` | 🔴 VIGIe | propriétaire des données, autorisations, secrets, services externes, décisions prises |
| `metier` | 🟤 MÉTis | sources des règles, expert humain, précisions et arrondis |

Sections transverses : « Performance » (architect, dev, qa ; skill `performance`), « Contrats d'API »
(architect, dev, qa ; skill `contrats-api`), « Évolution des données » (architect, dev, qa, securite ; skill
`evolution-donnees`), « Versions » et « Revues spécialisées » (orchestrator ; skill `versions-et-nouveautes`).
Projet sans API ou sans stockage : retirer la section correspondante.

Ne pas ajouter `applyTo` ni renommer en `*.instructions.md` : ces fichiers ne doivent pas être chargés
automatiquement par Copilot ; chaque agent lit uniquement le sien.

Valeur non déterminable depuis le code → conserver le placeholder et le signaler.

## 5. Documentation de base

- `docs/ARCHITECTURE.md` absent → le créer depuis le modèle d'architecture de `<src>` **sous ce nom exact**
  (sans `.template` ni suffixe d'outil : jamais `docs/ARCHITECTURE.copilot.md`), puis le remplir.
  Modèle copié dans `docs/` du projet (copie du dépôt transverse) → signaler à 👤 qu'il peut être retiré.
- `docs/ARCHITECTURE.copilot.md` présent (doublon d'une ancienne initialisation) → reprendre son contenu dans
  `docs/ARCHITECTURE.md`, puis signaler à 👤 qu'il peut être retiré (ne pas le supprimer soi-même).
- `docs/adr/` absent → le créer avec `<src>/docs/adr/ADR-TEMPLATE.md`.
- `.github/PLANS.md` absent → le copier depuis `<src>/.github/PLANS.md`.
- `docs/plans/README.md` absent → créer l'index des plans (vide).

## 6. Outils d'analyse (optionnels)

Graphify (knowledge graph) et Archify (analyse d'architecture) : skills `graphify-usage` et `archify-usage`.
Détecter, sans rien installer :
- **Graphify** : `graphify-out/graph.json` présent, ou commande `graphify` disponible.
- **Archify** : skill `archify` dans `.github/skills/archify/` ou `~/.copilot/skills/archify/`.

Selon le résultat :
1. **Aucun** → le signaler au 👤 avec l'intérêt de chacun et les commandes d'installation (Graphify :
   `uv tool install graphifyy` puis `graphify install` (plateforme Copilot : `graphify --help`) ; Archify : `npx -y skills@latest add
   https://archify.si --skill archify --agent github-copilot --copy --yes`). Retirer la section « Outils d'analyse »
   des fichiers de rôle.
2. **Présent(s)** :
   - `.gitignore` : ajouter `graphify-out/` et les sorties Archify (`.archify/*` puis `!.archify/*.config.json`) ;
     skill `archify` installé dans le projet → `.github/skills/archify/` aussi (copie locale, non versionnée).
   - `.graphifyignore` (Graphify) : exclure sorties (`graphify-out/`, `.archify/`, `.github/skills/archify/`),
     dépendances et builds, config IDE, fichiers générés volumineux.
   - `.archify/analysis.config.json` (Archify) : `exclude` (mêmes motifs) + `boundaries` traduisant les couches du
     fichier de rôle `architect` ; règles **proposées** au 👤, jamais inventées.
   - Fichiers de rôle : remplir les placeholders de la section « Outils d'analyse » (chemin, langage, config, god
     nodes lus dans `graphify-out/GRAPH_REPORT.md`, référence de findings = première analyse).
3. Construire ou mettre à jour le graphe, lancer la première analyse = **décision 👤** (coût, durée) : le proposer.

## 7. Livrer

Résumer : fichiers créés/modifiés, valeurs détectées (avec leur source), **placeholders restants**,
points à valider par 👤.

## ✅ Checklist

- [ ] `.github/copilot-instructions.md` créé ou fusionné, sections génériques intactes
- [ ] Conventions des 8 rôles remplies dans `.github/instructions/roles/<rôle>.md` (placeholders restants listés)
- [ ] Ancien format `.github/instructions/<rôle>.instructions.md` signalé s'il existe
- [ ] Commandes build/lint/test réelles renseignées
- [ ] `docs/ARCHITECTURE.md` (nom exact, aucun doublon `ARCHITECTURE.copilot.md`) et `docs/adr/` présents
- [ ] Garde-fou : plugin → fourni par le plugin, rien dans le projet ; copie → `.github/hooks/guard.json` présent
  (sinon signalé)
- [ ] Outils d'analyse détectés : ignores + configs posés, ou section des fichiers de rôle retirée
- [ ] Aucune référence à un fichier inexistant
- [ ] Langue française pour le texte narratif
