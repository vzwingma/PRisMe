---
name: init-harness
description: "Initialise le harnais multi-agents dans un projet (nouveau ou existant) : analyse du code, CLAUDE.md depuis le template, conventions par rôle, docs/ARCHITECTURE.md. Usage : /init-harness [type de projet ou consignes]."
argument-hint: "[type de projet ou consignes]"
disable-model-invocation: true
---

# Initialisation du harnais multi-agents

Consignes de l'utilisateur (optionnel) : $ARGUMENTS

> **Source des modèles** (`<src>` ci-dessous) :
> - **plugin `prisme`** (recommandé) : `${CLAUDE_PLUGIN_ROOT}` — agents, skills génériques et garde-fou viennent
>   du plugin : ne **pas** les copier dans le projet ;
> - **copie du dépôt transverse** : racine du projet, avec `.claude/agents/` (8 agents) et `.claude/skills/` copiés.
>
> Modèles requis dans `<src>` : `.claude/PLANS.md`, `.claude/CLAUDE.template.md`, `.claude/skills/conventions-*/`,
> `docs/ARCHITECTURE.template.md`, `docs/adr/ADR-TEMPLATE.md`. Absents → lister les fichiers manquants et s'arrêter.

## 1. Détecter l'état du projet

- **Nouveau** : pas de `.claude/CLAUDE.md` → partir de `<src>/.claude/CLAUDE.template.md`.
- **Existant** : `.claude/CLAUDE.md` présent → **conserver** ses sections projet, ne remplacer que les
  sections génériques (agents, workflow, plans) par celles du template.
- **Ancien format** : fichiers `.claude/instructions/*.instructions.md` présents → reprendre leurs valeurs
  dans les conventions par rôle (étape 4), puis signaler à 👤 que ces fichiers peuvent être retirés.
- **Plans dans `.claude/plans/`** (ancien emplacement, chemin protégé : chaque écriture demande confirmation) →
  proposer `git mv .claude/plans docs/plans` et mettre à jour les liens (ADR 004 du dépôt transverse).
- **Historique des agents** : `.claude/CHANGELOG.md` laissé par une ancienne copie (titre « Agents — Historique des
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

## 3. Générer `.claude/CLAUDE.md`

1. Copier le template (ou fusionner, cas existant).
2. Remplacer chaque placeholder `[...]` par la valeur observée.
3. Supprimer les sections `[📌 SECTION À COMPLÉTER : …]` une fois remplies.
4. Conserver intactes les sections génériques (agents, workflow, plans d'action).

## 4. Remplir les conventions par rôle

<!-- claude-only -->
Skills de conventions propres au projet (un par rôle), préchargés par chaque agent. Absentes du projet → copier
`<src>/.claude/skills/conventions-<rôle>/SKILL.md` vers `.claude/skills/conventions-<rôle>/SKILL.md`, puis remplir
leurs placeholders :

| Skill | Agent | Valeurs clés |
|---|---|---|
| `.claude/skills/conventions-orchestrator/SKILL.md` | ⚫ MAINa | commandes de vérification, règles d'orchestration propres au projet |
| `.claude/skills/conventions-architect/SKILL.md` | 🟠 ARCos | couches, état partagé, accès données, routage, bibliothèques autorisées |
| `.claude/skills/conventions-dev/SKILL.md` | 🔵 DEVon | stack + versions, commandes build/lint/test, nommage, patterns |
| `.claude/skills/conventions-qa/SKILL.md` | 🟢 QALvin | framework de test, commandes, mocks, seuil de couverture |
| `.claude/skills/conventions-doc/SKILL.md` | 🟣 DOCly | fichiers de doc, langue, changelog, diagrammes |
| `.claude/skills/conventions-ux/SKILL.md` | 🟡 UXia | lancement de l'app, largeurs, thèmes, comptes de test, écarts d'ergonomie (sans interface → « Sans objet ») |
| `.claude/skills/conventions-securite/SKILL.md` | 🔴 VIGIe | propriétaire des données, autorisations, secrets, services externes, décisions prises |
| `.claude/skills/conventions-metier/SKILL.md` | 🟤 MÉTis | sources des règles, expert humain, précisions et arrondis |

Sections transverses : « Performance » (architect, dev, qa ; skill `performance`), « Contrats d'API »
(architect, dev, qa ; skill `contrats-api`), « Évolution des données » (architect, dev, qa, securite ; skill
`evolution-donnees`), « Versions » et « Revues spécialisées » (orchestrator ; skill `versions-et-nouveautes`).
Projet sans API ou sans stockage : retirer la section correspondante.

Remplacer aussi `[NOM_DU_PROJET]` dans le `description` du frontmatter. Retirer la mention « Template »
une fois tous les placeholders remplis.
<!-- /claude-only -->

Valeur non déterminable depuis le code → conserver le placeholder et le signaler.

<!-- claude-only -->
## 5. Garde-fous déterministes

Plugin `prisme` : le hook `PreToolUse` (`guard.sh`) est fourni par le plugin ; ne pas l'ajouter au projet. Copie du
dépôt transverse : `.claude/hooks/` (`guard.sh`, `role-boundaries.conf`) et `.claude/settings.template.json` copiés.

1. **Settings** : fusionner `<src>/.claude/settings.template.json` dans `.claude/settings.json` (créer si absent ;
   si présent, **ajouter** les entrées `permissions.deny` / `ask` sans retirer l'existant). Hook `PreToolUse` :
   à ajouter **seulement** hors plugin (sinon le garde-fou tournerait deux fois).
2. **`.copilotignore`** : pour chaque motif, ajouter `Read(./<motif>)` et `Edit(./<motif>)` dans
   `permissions.deny` (dossier `dist/` → `Read(./dist/**)`). Le hook `guard.sh` lit aussi ce fichier.
3. **Frontières de rôle** : copier `<src>/.claude/hooks/role-boundaries.conf` dans `.claude/hooks/` seulement pour
   l'adapter aux conventions réelles (motifs des fichiers de test, dossier de documentation) ; absent du projet →
   `guard.sh` applique celui du plugin.
4. **Fins de ligne** : ajouter `*.sh text eol=lf` à `.gitattributes` (bash refuse les CRLF).
5. Prérequis : bash (Git Bash sous Windows). Le signaler si absent : seules les règles `deny` s'appliquent alors.
6. Vérifier `.claude/settings.json` : JSON valide ; hors plugin, hook pointant sur `${CLAUDE_PROJECT_DIR}/.claude/hooks/guard.sh`.
   Les settings s'appliquent au **prochain démarrage** de session.
<!-- /claude-only -->

## 6. Documentation de base

- `docs/ARCHITECTURE.md` absent → le créer depuis `<src>/docs/ARCHITECTURE.template.md` **sous ce nom exact**
  (sans `.template` ni suffixe d'outil : jamais `docs/ARCHITECTURE.copilot.md`), puis le remplir.
  Modèle copié dans `docs/` du projet (copie du dépôt transverse) → signaler à 👤 qu'il peut être retiré.
- `docs/ARCHITECTURE.copilot.md` présent (doublon d'une ancienne initialisation) → reprendre son contenu dans
  `docs/ARCHITECTURE.md`, puis signaler à 👤 qu'il peut être retiré (ne pas le supprimer soi-même).
- `docs/adr/` absent → le créer avec `<src>/docs/adr/ADR-TEMPLATE.md`.
- `.claude/PLANS.md` absent → le copier depuis `<src>/.claude/PLANS.md`.
- `docs/plans/README.md` absent → créer l'index des plans (vide).

## 7. Outils d'analyse (optionnels)

Graphify (knowledge graph) et Archify (analyse d'architecture) : skills `graphify-usage` et `archify-usage`.
Détecter, sans rien installer :
- **Graphify** : `graphify-out/graph.json` présent, ou commande `graphify` disponible.
- **Archify** : skill `archify` dans `.claude/skills/archify/` ou `~/.claude/skills/archify/`.

Selon le résultat :
1. **Aucun** → le signaler au 👤 avec l'intérêt de chacun et les commandes d'installation (Graphify :
   `uv tool install graphifyy` puis `graphify install` ; Archify : `npx -y skills@latest add https://archify.si
   --skill archify --agent claude-code --copy --yes`). Retirer la section « Outils d'analyse » des conventions.
2. **Présent(s)** :
   - `.gitignore` : ajouter `graphify-out/` et les sorties Archify (`.archify/*` puis `!.archify/*.config.json`) ;
     skill `archify` installé dans le projet → `.claude/skills/archify/` aussi (copie locale, non versionnée).
   - `.graphifyignore` (Graphify) : exclure worktrees `.claude/worktrees/`, sorties (`graphify-out/`, `.archify/`,
     `.claude/skills/archify/`), dépendances et builds, config IDE, fichiers générés volumineux.
   - `.archify/analysis.config.json` (Archify) : `exclude` (mêmes motifs) + `boundaries` traduisant les couches de
     `conventions-architect` ; règles **proposées** au 👤, jamais inventées.
   - Conventions : remplir les placeholders de la section « Outils d'analyse » (chemin, langage, config, god nodes
     lus dans `graphify-out/GRAPH_REPORT.md`, référence de findings = première analyse).
3. Construire ou mettre à jour le graphe, lancer la première analyse = **décision 👤** (coût, durée) : le proposer.

## 8. Livrer

Résumer : fichiers créés/modifiés, valeurs détectées (avec leur source), **placeholders restants**,
points à valider par 👤.

## ✅ Checklist

- [ ] `.claude/CLAUDE.md` créé ou fusionné, sections génériques intactes
- [ ] Conventions des 8 rôles remplies (placeholders restants listés)
- [ ] Commandes build/lint/test réelles renseignées
- [ ] `docs/ARCHITECTURE.md` (nom exact, aucun doublon `ARCHITECTURE.copilot.md`) et `docs/adr/` présents
<!-- claude-only -->
- [ ] `.claude/settings.json` fusionné (deny/ask + hook), motifs `.copilotignore` convertis, `role-boundaries.conf` adapté
<!-- /claude-only -->
- [ ] Outils d'analyse détectés : ignores + configs posés, ou section des conventions retirée
- [ ] Aucune référence à un fichier inexistant
- [ ] Langue française pour le texte narratif
