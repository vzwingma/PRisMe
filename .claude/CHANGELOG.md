# Agents — Historique des versions

> Ce fichier centralise l'historique des changements de tous les agents.
> Chaque agent référence ce fichier à la place du bloc inline `> **Changements...`.

---

## Manifeste `.claude-plugin` : agents et skills manquants déclarés — 2026-12-31

- `.claude-plugin/plugin.json` ne déclarait que 5 agents et 14 skills : ajout d'UXia, VIGIe, MÉTis et de 11 skills
  (`uxia`, `vigie`, `metis`, `format-externe`, `versions-et-nouveautes`, `ergonomie`, `performance`, `contrats-api`,
  `evolution-donnees`, `graphify-usage`, `archify-usage`). Plugin Copilot non touché (il déclare des dossiers).
- `check-harness.ps1` échoue si un agent ou un skill (hors `conventions-*`) manque au manifeste, ou si un chemin
  déclaré n'existe pas.

---

## Licence GPL v3 ou ultérieure — 2026-12-31

- Ajout de `LICENSE` (texte officiel) et de `NOTICE.md` (droits d'auteur, exception pour les modèles copiés dans les
  projets, composants tiers), livrés dans `dist/claude`, `dist/copilot` et les paquets `.zip`.
- Manifestes des plugins : `GPL-3.0-or-later` au lieu de `MIT` (versions v0.9.0 à v1.0.0 publiées avec `MIT`).

---

## Modèles des agents Copilot : liste ordonnée — 2026-12-21

- Champ `model` des agents Copilot = liste essayée dans l'ordre : nom du sélecteur (VS Code), identifiant CLI,
  `auto`, ex. `['Claude Opus 5.5 (copilot)', claude-opus-5.5, auto]`. Copilot CLI ne résolvait pas le seul nom
  `(copilot)`. Source : `ModelMap` (`scripts/copilot-mapping.psd1`) ; `check-harness.ps1` exige ce format.

---

## Modèles des agents Copilot : noms du sélecteur — 2026-12-21

- Champ `model` des agents Copilot générés : `Claude Opus 5.5 (copilot)`, `Claude Sonnet 5.5 (copilot)`,
  `Claude Haiku 5.5 (copilot)` au lieu des identifiants `claude-*-5.5`, refusés par VS Code
  (« 400 The requested model is not supported »). `check-harness.ps1` exige ce format.

---

## Guide de démarrage Copilot : troisième revue — 2026-12-20

- FAQ « tout copier » : 8 modèles de conventions (exigés par `/init-harness`), et rien à copier avec le plugin.
- Vérification rapide : agents, skills et garde-fou contrôlés selon le parcours (plugin ou copie).
- FAQ de copie : dépôt source nommé (`vzwingma/prisme`) ; le modèle d'architecture Copilot y porte le nom
  `ARCHITECTURE.copilot.template.md` (paquet `.zip` : étape 1).

---

## Paquet Copilot : seconde revue — 2026-12-19

- **Historique des agents non livré** (choix maintenu) : `versions-et-nouveautes` distingue le CHANGELOG **du projet**
  de l'historique PRisMe ; `/init-harness` signale une ancienne copie sans la supprimer ; guide de démarrage :
  section « Mettre à jour une installation par copie ».
- **Guide de démarrage** : deux parcours explicites (plugin recommandé → étape 2 ; copie en alternative) ; modèle
  d'architecture Copilot : une commande pour le paquet, une pour un clone (`ARCHITECTURE.copilot.template.md` copié
  sous le nom `ARCHITECTURE.template.md`).
- **`/init-harness`** (Copilot) : garde-fou vérifié seulement hors plugin ; ancien format `*.instructions.md` couvert
  pour les 8 rôles.

---

## Paquet Copilot corrigé (revue d'un dépôt cible) — 2026-12-19

- **Paquet et `dist/`** : `CHANGELOG.md` (historique de PRisMe) et `README.copilot.md` (guide de ce dépôt) ne sont
  plus distribués ; les agents lient leur historique en absolu. Côté Copilot, le modèle d'architecture est livré
  sous le nom `docs/ARCHITECTURE.template.md` (généré ici en `ARCHITECTURE.copilot.template.md`).
- **Synchro** : références `conventions-<rôle>` converties aussi dans les modèles de rôle ; noms d'outils Claude
  cités (`Bash`, `Read`, `Grep`…) convertis en alias Copilot (`execute`, `read`, `search`…).
- **`/init-harness`** (Copilot) : conventions des 8 rôles (`ux`, `securite`, `metier` compris) ; check-list
  « 8 rôles » (Claude et Copilot) ; template d'instructions : 8 rôles.
- **Agents de revue** (UXia, VIGIe, MÉTis) : sous Copilot, lecture seule **par consigne** (aucun hook ne bloque
  leurs écritures). MAINa : consigne VIGIe « points de contrôle 1-8 ».
- **Garde-fou Copilot** : `guard.json` se replie sur `.github/hooks` quand `COPILOT_HOOK_DIR` est absent (VS Code :
  le hook échouait et refusait toutes les commandes shell).
- **Archivage** : sous Copilot, le garde-fou refuse toujours `git rm` (motif `rm`) : 👤 lance la commande.
- **Diagrammes** : 8 agents, lancement neutre (`--agent MAINa`), commandes `/maina-help`, `/init-harness`, `/uxia`,
  `/vigie`, `/metis`.

---

## Nom du fichier d'architecture en mode Copilot — 2026-12-19

- `init-harness` : `docs/ARCHITECTURE.md` créé **sous ce nom exact** depuis le modèle (jamais `ARCHITECTURE.copilot.md`) ;
  doublon `docs/ARCHITECTURE.copilot.md` existant → contenu repris dans `docs/ARCHITECTURE.md`, retrait signalé à 👤.
- `update-harness` : signale ce doublon. En-tête du template d'architecture : nom cible explicite.

---

## Guides contrats d'API et évolution des données — 2026-12-18

- Deux skills génériques **optionnels**, non préchargés (issues #13, #14, plan 011), même forme que `ergonomie` /
  `performance` : `contrats-api` (API fournie : erreurs à code stable, pagination bornée, versionnage et changements
  cassants, idempotence, délais et réessais, tests de contrat) et `evolution-donnees` (étendre puis contracter,
  aller-retour et rejeu testés, volumes et durée, reprise des données existantes, aucune perte sans décision 👤).
- 🟠 ARCos v4.15, 🔵 DEVon v4.13, 🟢 QALvin v4.14, 🔴 VIGIe v1.1 : pointeur vers ces skills. Valeurs projet :
  sections « Contrats d'API » et « Évolution des données » des `conventions-{architect,dev,qa}`
  (+ `conventions-securite` pour les données).

---

## Agents de revue et « test d'abord » — 2026-12-18

- Trois agents de revue **en lecture seule**, consultés par ⚫ MAINa **sur critère** (plan 010, ADR 009, repris d'un
  fork) : 🟡 UXia (écran), 🔴 VIGIe (accès, données privées, secrets, tiers, valeurs externes), 🟤 MÉTis (règle
  métier documentée). Conventions `conventions-{ux,securite,metier}`, commandes `/uxia`, `/vigie`, `/metis`,
  frontière `deny *` dans `role-boundaries.conf`.
- Correctif de bug : 🟢 QALvin écrit d'abord le test qui le reproduit (rouge), 🔵 DEVon corrige sans le modifier.
- Nouveaux skills : `format-externe`, `versions-et-nouveautes` (journal des nouveautés optionnel par projet),
  `ergonomie`, `performance` (optionnels, non préchargés). Modèles : MAINa `sonnet`, DOCly `haiku`.

---

## Outils d'analyse Graphify et Archify — 2026-12-18

- Deux skills génériques, **optionnels** (issue #4, plan 009, ADR 008) : `graphify-usage` (knowledge graph
  `graphify-out/`) et `archify-usage` (analyse d'architecture `code-analysis` + diagrammes). Non préchargés :
  invoqués seulement si l'outil est présent ; absent → `Grep`/`Read`. Installation ou
  mise à jour (graphe ancien, grosse modification) proposée au 👤, jamais faite par un agent.
- ⚫ MAINa v1.11, 🟠 ARCos v4.13, 🔵 DEVon v4.11, 🟢 QALvin v4.12, 🟣 DOCly v4.9 : pointeur vers ces skills dans
  « Spécificités projet ». Valeurs projet (god nodes, couches, langage, référence de findings) : nouvelle section
  « Outils d'analyse » des conventions par rôle.
- `gate-protocol` : revue avant Gate #2 enrichie (analyse Archify relancée, `graphify explain` sur les classes
  modifiées). `/init-harness` détecte les outils, pose ignores et configs ; `/update-harness` signale les écarts
  et les skills projet en double.

---

## Archivage des plans complétés — 2026-12-18

- ⚫ MAINa v1.10 : au `GO` du Gate #4, le plan devient seule trace de l'initiative. Bilan utile des rapports repris
  dans le plan (section « 🧾 Bilan »), liens vers les rapports passés en permalien git, plan déplacé dans
  `docs/plans/archive/`, dossier `<NO>_reports/` retiré par `git rm` (seule exception à « jamais supprimer »,
  confirmée par 👤). Procédure : skill `gate-protocol` § « Archivage à la clôture » ; `PLANS.md` aligné.

---

## Plugin GitHub Copilot CLI — 2026-12-17

- Le harnais est aussi un plugin **GitHub Copilot CLI** `prisme@vzwingma` : marketplace
  `.github/plugin/marketplace.json`, plugin servi depuis la branche générée `dist/copilot` (même release que
  `dist/claude`). <!-- copilot-literal `/init-harness` accepte le dossier d'installation du plugin comme source des modèles. -->

---

## Branche de distribution et versions — 2026-12-17

- Le plugin `prisme@vzwingma` est servi depuis la branche générée `dist/claude` (fichiers Claude seuls), écrite
  uniquement par l'Action `dist-branches` à chaque release `vX.Y.Z`, qui fixe `"version"` dans `plugin.json`.
  Départ en `0.9.0`. Aucun changement pour les projets consommateurs ni pour le comportement des agents
  (ADR 007, [`PLUGIN.md`](../PLUGIN.md)).

---

## Outils MCP du projet — 2026-12-17

- <!-- claude-only -->⚫ MAINa, 🔵 DEVon et 🟢 QALvin n'ont plus de liste `tools` fermée : ils héritent des outils de la
  session, dont les serveurs MCP propres à chaque projet (décrits dans ses `conventions-<rôle>`). 🟠 ARCos (lecture
  seule) et 🟣 DOCly gardent leur liste. Cloisonnement des écritures inchangé (hook `guard.sh`, `role-boundaries.conf`).<!-- /claude-only --><!-- copilot-literal Aucun changement côté Copilot : `tools` des trois agents fixé dans `scripts/copilot-mapping.psd1`. -->

---

## Renommage PRisMe — 2026-12-17

- Le harnais s'appelle désormais **PRisMe** et le plugin `vzw-agents` devient `prisme` : préfixes `/prisme:…` et
  `prisme:<Agent>`, installation `prisme@vzwingma`. Migration : [`PLUGIN.md`](../PLUGIN.md). Aucun changement de
  comportement des agents.
- README racine réécrit (présentation de PRisMe) ; `.claude/README.md` corrigé (source de vérité, structure,
  cible Copilot). Le guide Copilot est généré en `.github/README.copilot.md` : un `.github/README.md` masquait le
  README racine sur GitHub.

---

<!-- claude-only -->
## Synchronisation GitHub Copilot — 2026-12-15

- Aucun changement de comportement côté Claude. Blocs `copilot-only` des agents, skills et docs alignés sur la cible
  GitHub Copilot CLI validée (branche `fix/revalidate_gh_copilot`) ; variantes `SKILL.copilot.md` pour `init-harness`
  et `maina` ; versions des agents incrémentées (source partagée).
- Générateur `scripts/sync-claude-to-github.ps1` : champ Copilot `skills:`, MAINa `disable-model-invocation: true`
  (plus de champ `agents:`), conventions en `.github/instructions/roles/<rôle>.template.md` sans `applyTo`, hook
  garde-fou Copilot copié depuis `scripts/copilot-assets/hooks/`, marqueur `copilot-literal` (texte non substitué).

---

<!-- /claude-only -->
<!-- copilot-literal
## Migration GitHub Copilot CLI — 2026-12-15

Audit de compatibilité du harnais (porté depuis Claude Code) avec GitHub Copilot CLI `1.0.128-0`, puis correction.

- **Agents** : champ `agents:` de MAINa retiré (ignoré avec avertissement par la CLI) ; MAINa en
  `disable-model-invocation: true` (agent principal uniquement : `copilot --agent MAINa` / `/agent MAINa`) ;
  préchargement des skills par le champ `skills:` (vérifié : précharge, ne restreint pas) ; liens
  `.github/README.md` (inexistant) → `.github/agents/README.md`.
- **Conventions par rôle** : `.github/instructions/<rôle>.instructions.template.md` →
  `.github/instructions/roles/<rôle>.template.md`, sans `applyTo` ; fichiers générés `roles/<rôle>.md`, lus
  uniquement par l'agent concerné (le motif `*.instructions.md` les aurait chargés dans toutes les sessions).
  Références aux skills `conventions-*` (supprimées) corrigées.
- **Skills** : `/init-harness` réparé (modèles requis inexistants, source plugin `${CLAUDE_PLUGIN_ROOT}`,
  contradiction « ancien format », étape manquante) ; `/update-harness` aligné ; `/maina` n'invoque plus MAINa en
  sous-agent et rappelle comment le lancer (`/agent MAINa`, `copilot --agent MAINa -i "…"`).
- **Garde-fou** : hook `preToolUse` `.github/hooks/guard.json` (`guard.ps1` / `guard.sh`, motifs partagés
  `guard-patterns.txt`) qui refuse les commandes shell destructives des règles absolues ; `.gitattributes`
  (`*.sh` en LF).
- **Retraits** : skills Claude non portables (`cavecrew`, suite `caveman*`) ; références aux scripts
  `sync-claude-to-github.ps1`, `check-harness.ps1`, `copilot-mapping.psd1` et au plugin `vzw-agents`.
- **Docs** : `README.md` réaligné sur `QUICK_START_COPILOT.md` (plus de prompt files VS Code, `SETUP_CHECKLIST.md`,
  `.github/plans/`) ; section « Mode communication » du template neutre (mode concis) ; `.claude/CLAUDE.md` et
  `claude --agent` remplacés ; exemples de plans inexistants retirés de `PLANS.md`.

---
-->

## Mode « dev senior paresseux » (Ponytail) — 2026-12-15

- DEVon adopte le plus petit changement complet : périmètre et impacts listés avant d'écrire, échelle de
  réutilisation (existant → standard → dépendance installée → minimum de code), règles de raccourci et liste de ce
  qu'il ne faut jamais sacrifier. Tests et fixtures cassés restent à 🟢 QALvin (frontière de rôle).

---

## Principes de codage — 2026-12-14

- Nouveau skill `principes-codage`, adapté des Karpathy Guidelines (MIT) : hypothèses explicites avant d'agir,
  simplicité d'abord, modifications chirurgicales, exécution pilotée par des critères vérifiables. Préchargé par
  ARCos, DEVon et QALvin ; ajouté au plugin `vzw-agents`.
- `plan-creation` : critères et tâches vérifiables (`→ vérif : …`). `gate-protocol` : contrôle du diff avant Gate #2.

---

## Plugin `vzw-agents` — 2026-12-14

- Le dépôt devient un **plugin Claude Code** (`.claude-plugin/plugin.json`) et une **marketplace** (`vzwingma`,
  `.claude-plugin/marketplace.json`) : 5 agents, les skills génériques et le garde-fou `PreToolUse`
  (`.claude/hooks/hooks.json`). Les skills `conventions-*` restent propres à chaque projet (copiées par `/init-harness`).
- En plugin, agents et skills sont préfixés : `vzw-agents:MAINa`, `/vzw-agents:maina`… Les agents préchargent les skills
  génériques sous les deux noms (`plan-creation` et `vzw-agents:plan-creation`) ; le nom absent est ignoré.
- `/arcos`, `/devon`, `/qalvin`, `/docly` : délégation par l'outil `Agent` (nom court ou `vzw-agents:<Agent>`) au lieu de
  `context: fork` + `agent:`, dont la résolution des agents de plugin n'est pas documentée.
- `guard.sh` : préfixe de plugin ignoré dans `agent_type` ; `role-boundaries.conf` lu dans le projet, sinon dans le plugin.
- `/init-harness` : copie les modèles depuis le plugin (`${CLAUDE_PLUGIN_ROOT}`) ; ne recopie plus agents, skills ni hook.

---

## Audit des prompts — 2026-12-14 (skills)

- `conventions-orchestrator` : suppression de l'exception « tâche triviale » (contredisait la frontière de rôle de MAINa).
- `parallel-guide` : parallélisation dans le même checkout sur fichiers disjoints ; worktree seulement à la demande
  du 👤, qui fusionne (MAINa ne modifie pas le code). Aucune version d'agent modifiée.

---

## AP 006 — 2026-10-15

- Documentation alignée sur la projection vérifiée vers GitHub Copilot CLI uniquement.
- Limites observées, mapping des outils/modèles, chargement des skills, contrôles, packages et scénarios
  documentés ; aucune version d'agent modifiée.

---

## ⚫ MAINa

- **v1.0** : Création nouvel agent maitre-orchestrateur. Point d'entrée principal, support `/help` et `@MAINa /help`, orchestration stricte ARCos → DEVon → QALvin → DOCly avec validations humaines entre phases.
- **v1.1** : Renommage commande `/help` → `/maina-help`. Création Skill `maina-help` (applyTo: **) pour aide orchestration. Version MAINa passe à v1.1.
- **v1.2** : MAINa prend responsabilité création Plan d'Action (skill plan-creation). Peut consulter ARCos (et autres agents) pour analyse solutions + recommandation avant rédiger le plan. ARCos redevient expert consulté — ne crée plus le plan. Workflow mis à jour : consultation ARCos → MAINa produit plan en mode PLAN → validation humaine obligatoire → implémentation.
- **v1.2 → v1.3** : Bloc sécurité allégé — opérations destructives + `.copilotignore` externalisés vers skills `safety-rules` et `copilotignore` (`applyTo: **`). Règle MAINa-spécifique (pas de clôture sans validations 👤) conservée.
- **v1.3 → v1.4** : Ajout lecture `.claude/instructions/orchestrator.instructions.md` au démarrage pour appliquer les spécificités projet MAINa.
- **v1.4 → v1.5** (AP 005 P2-P8) : Frontmatter natif (`model: opus`, `tools` explicites dont `AskUserQuestion`/`Agent`/`SendMessage`, `skills: [plan-creation]`, `color`) ; retrait `applyTo`/`agents`. Conçu pour tourner en **agent principal** de session : un sous-agent n'a pas `AskUserQuestion` → gates impossibles. Gates numérotés #0→#4 et consignés dans le « Journal des gates » ; questions des sous-agents relayées via section `❓ Questions pour 👤` ; plus de parallélisation entre phases séparées par un gate. Version sortie de la description. P3 : préchargement skill `conventions-orchestrator` (remplace la lecture de `.claude/instructions/orchestrator.instructions.md`). P5 : skill `gate-protocol` préchargé (preuves par gate, revue `/code-review` + `/security-review` avant Gate #2, GO/AJUSTER/STOP, journal) ; délégations exigeant le bloc `handoff` ; ADR `Proposée` avant Gate #1, `Acceptée` au GO. P8 : Plans d'Action dans `docs/plans/` (ADR 004).
- **v1.5 → v1.6** (plugin `vzw-agents`, 2026-12-14) : Lancement et délégation documentés en plugin (`claude --agent vzw-agents:MAINa`, `subagent_type` `vzw-agents:<Agent>`) ; skills génériques préchargés aussi sous leur nom qualifié `vzw-agents:`.
- **v1.6 → v1.7** (principes de codage, 2026-12-14) : Intake : critères d'acceptation vérifiables, hypothèses et interprétations explicitées (skill `principes-codage`).
- **v1.7 → v1.8** (migration Copilot CLI, 2026-12-15) : <!-- claude-only -->aucun changement côté Claude (projection Copilot uniquement).<!-- /claude-only --><!-- copilot-literal `agents:` retiré, `disable-model-invocation: true` (agent principal uniquement), `skills: [plan-creation, gate-protocol]`, conventions `.github/instructions/roles/orchestrator.md`, délégation par l'outil `agent`. -->
- **v1.8 → v1.9** (outils MCP du projet, 2026-12-17) : <!-- claude-only -->Champ `tools` retiré : l'agent hérite de tous les outils de la session, dont les serveurs MCP déclarés par le projet (AWS, MongoDB Atlas, SonarQube…), sans nom de serveur dans le harnais.<!-- /claude-only --><!-- copilot-literal aucun changement côté Copilot (`tools` fixé dans `scripts/copilot-mapping.psd1`). -->
- **v1.9 → v1.10** (archivage des plans, 2026-12-18) : au `GO` du Gate #4, archivage du plan (bilan repris, liens en permalien git, `git mv` vers `archive/`) et retrait de ses rapports par `git rm` (skill `gate-protocol`).
- **v1.10 → v1.11** (outils d'analyse, 2026-12-18) : « Spécificités projet » → skills optionnels `graphify-usage` / `archify-usage` si l'outil est présent (`graphify-out/`, skill `archify`) ; absent → `Grep`/`Read`, sans installation (ADR 008).
- **v1.11 → v1.12** (agents de revue, 2026-12-18, plan 010) : modèle `sonnet` ; revues 🟡 UXia / 🔴 VIGIe / 🟤 MÉTis sur critère (table, délégations) ; correctif « test d'abord » (QALvin avant DEVon) ; Gate #4 : version + CHANGELOG (skill `versions-et-nouveautes`) (ADR 009).
- **v1.12 → v1.13** (paquet Copilot, 2026-12-19) : lien d'historique absolu (CHANGELOG non distribué) ; consigne VIGIe : points de contrôle 1-8 (VIGIe v1.1 en compte 8).

---

## 🟠 ARCos

- **v2.0 → v2.1** : Migration wiki → `/docs`. Ajout responsabilité ADR dans `docs/adr/`.
- **v2.1 → v2.2** : Ajout lecture obligatoire `docs/ARCHITECTURE.md` au démarrage.
- **v2.2 → v2.3** : Index plans simplifié (sans phases) + màj obligatoire `.claude/plans/README.md` lors changement statut plan.
- **v2.3 → v2.4** : Ajout étape obligatoire présentation ≥2 solutions avec analyse avantages/inconvénients/risques/impacts + recommandation, avant décision humaine.
- **v2.4 → v2.5** : Extraction procédures Plans Action et /fleet en skills partagés (`.claude/skills/`). Sections AP et /fleet réduites aux spécificités ARCos (orchestration, création plan).
- **v2.5 → v2.6** : Alignement sur nouvelle arborescence vrais skills (`.claude/skills/<nom>/SKILL.md`).
- **v2.6 → v2.7** : Ajout skill `adr-writing` (`.claude/skills/adr-writing/SKILL.md`). ARCos prépare contenu ADR, DOCly rédige fichier. Référence explicite skill après accord humain sur solution.
- **v2.7 → v2.8** : Ajout interdictions opérations destructives.
- **v2.8 → v2.9** : Ajout règle absolue respect `.copilotignore`.
- **v2.9 → v2.10** : Migration vers Sonnet 4.6 pour capacités planification/architecture améliorées.
- **v2.10 → v3.0** : Ajout instruction globale activation/usage du skill `caveman` et compression des consignes.
- **v3.0 → v3.1** : Suppression instruction globale caveman (déplacée vers skill `caveman-default`, `applyTo: "**"`). Évite chargements multiples par session.
- **v3.1 → v4.0** : Sync depuis OpenCode v4.0. Corps mis à jour. Frontmatter Claude conservé (model, tools). Chemins `.claude/` conservés.
- **v4.0 → v4.1** : Externalisation changelog dans ce fichier. Réduction taille agent ~2KB.
- **v4.1 → v4.2** : Descriptions frontmatter raccourcies. Relations inter-agents externalisées vers `.claude/README.md`.
- **v4.2 → v4.3** : ARCos recentré sur architecture/planification. MAINa devient point d'entrée orchestration.
- **v4.3 → v4.4** : Retrait responsabilité création Plan d'Action. MAINa crée le plan après consultation ARCos. ARCos = expert archi consulté, exécute tâches T*.* assignées. Section "Créer et Exécuter un Plan d'Action" remplacée par "Exécuter les tâches assignées".
- **v4.4 → v4.5** : Suppression contradictions résiduelles du modèle pré-MAINa (création WBS, orchestration inter-agents, « format sortie = plan »). ARCos recentré sur analyse & conception : propose un découpage candidat en entrée, MAINa crée et orchestre le Plan d'Action.
- **v4.5 → v4.6** : Suppression des blocs inline « opérations destructives » + « `.copilotignore` » (désormais couverts par skills `safety-rules` + `copilotignore`, `applyTo: **`). Remplacés par un rappel d'une ligne.
- **v4.6 → v4.7** : Élagage (214 → ~110 lignes) — fusion des 5 restatements du workflow (Coordination/Séquencement/Points contrôle/Cas limites), suppression des sections « Découpage travail » + « Tâches DEVon/QALvin/DOCly » du format de sortie (résidu du modèle créateur-de-plan). Corps aligné sur le frontmatter : ARCos = analyse + conception + découpage candidat en entrée à MAINa. Workflow global renvoyé à `.claude/README.md` (source unique).
- **v4.7 → v4.8** (AP 005 P2-P8) : Frontmatter natif (`model: opus`, `effort: high`, outils **lecture seule** `Read, Grep, Glob, WebFetch, WebSearch, Skill`, `skills: [adr-writing, plan-phase-execution]`) ; retrait `applyTo`/`agents`. Pas de `memory` (activerait Write/Edit). Pas d'échange direct avec 👤 : questions + point de décision rendus à MAINa (Gate #0). Rapport de phase rendu à MAINa qui l'écrit. P3 : préchargement skill `conventions-architect` (remplace la lecture de `.claude/instructions/architect.instructions.md`), section parallélisation → skill `parallel-guide`. P5 : bloc `handoff` en fin de réponse. P8 : Plans d'Action dans `docs/plans/` (ADR 004).
- **v4.8 → v4.9** (plugin `vzw-agents`, 2026-12-14) : Skills génériques préchargés aussi sous leur nom qualifié `vzw-agents:` (plugin).
- **v4.9 → v4.10** (principes de codage, 2026-12-14) : Skill `principes-codage` préchargé ; interprétations et hypothèses explicitées ; option la plus simple toujours comparée ; flexibilité seulement si demandée.
- **v4.10 → v4.11** (2026-12-15) : Construire vs acheter : ordre de réutilisation explicite (projet → standard → dépendance installée → nouvelle dépendance).
- **v4.11 → v4.12** (migration Copilot CLI, 2026-12-15) : <!-- claude-only -->aucun changement côté Claude (projection Copilot uniquement).<!-- /claude-only --><!-- copilot-literal `skills: [adr-writing, plan-phase-execution, principes-codage]` ; conventions `.github/instructions/roles/architect.md`. -->
- **v4.12 → v4.13** (outils d'analyse, 2026-12-18) : « Spécificités projet » → skills optionnels `graphify-usage` / `archify-usage` si l'outil est présent (`graphify-out/`, skill `archify`) ; absent → `Grep`/`Read`, sans installation (ADR 008).
- **v4.13 → v4.14** (agents de revue, 2026-12-18, plan 010) : cadrage : format externe → capture en 1re tâche (`format-externe`), volumes chiffrés et listes bornées (`performance`), revues spécialisées à prévoir.
- **v4.14 → v4.15** (guides API et données, 2026-12-18, plan 011) : cadrage : API fournie → routes listées, changement compatible / cassant (`contrats-api`) ; données stockées modifiées → changements classés, volume et durée, perte = décision 👤 (`evolution-donnees`).
- **v4.15 → v4.16** (paquet Copilot, 2026-12-19) : lien d'historique absolu (CHANGELOG non distribué).

---

## 🔵 DEVon

- **v1.9 → v2.0** : Ajout instruction parallélisation avec /fleet.
- **v2.0 → v2.1** : Ajout règle synchro obligatoire `.claude/plans/README.md` (index plans + statut global uniquement).
- **v2.1 → v2.2** : Extraction procédures Plans Action et /fleet en skills partagés (`.claude/skills/`). Section AP réduite aux spécificités DEVon.
- **v2.2 → v2.3** : Alignement sur nouvelle arborescence vrais skills (`.claude/skills/<nom>/SKILL.md`).
- **v2.3 → v2.4** : Ajout interdictions opérations destructives.
- **v2.4 → v2.5** : Ajout règle absolue respect `.copilotignore`.
- **v2.5 → v2.6** : Confirmation modèle Claude Sonnet 4.6 pour développement optimal.
- **v2.6 → v3.0** : Ajout instruction globale activation/usage du skill `caveman` et compression des consignes.
- **v3.0 → v3.1** : Suppression instruction globale caveman (déplacée vers skill `caveman-default`, `applyTo: "**"`). Évite chargements multiples par session.
- **v3.1 → v4.0** : Sync depuis OpenCode v4.0. Corps mis à jour. Frontmatter Claude conservé (model, tools). Chemins `.claude/` conservés.
- **v4.0 → v4.1** : Externalisation changelog dans ce fichier. Réduction taille agent ~2KB.
- **v4.1 → v4.2** : Description réduite. Delegation gardee concise ; workflow global deplace vers `.claude/README.md`.
- **v4.2 → v4.3** : Suppression des blocs inline « opérations destructives » + « `.copilotignore` » (couverts par skills `safety-rules` + `copilotignore`, `applyTo: **`).
- **v4.3 → v4.4** (AP 005 P2-P5) : Frontmatter natif (`model: sonnet`, `tools: Read, Edit, Write, Bash, Grep, Glob, TodoWrite, Skill`, `skills: [plan-phase-execution]`) ; retrait `applyTo`/`agents`. Tâches reçues du Plan d'Action (MAINa) ; preuve exigée (build + lint + tests existants) ; relais DOCly après Gate #3 uniquement ; questions via `❓ Questions pour 👤`. P3 : préchargement skill `conventions-dev` (remplace la lecture de `.claude/instructions/dev.instructions.md`), section parallélisation → skill `parallel-guide`. P5 : relais via bloc `handoff` (preuves build/lint/tests).
- **v4.4 → v4.5** (audit des prompts du 2026-12-14) : méthodologie, checklists et cas génériques condensés en une liste d'attendus et le livrable.
- **v4.5 → v4.6** (plugin `vzw-agents`, 2026-12-14) : Skills génériques préchargés aussi sous leur nom qualifié `vzw-agents:` (plugin).
- **v4.6 → v4.7** (principes de codage, 2026-12-14) : Skill `principes-codage` préchargé : minimum de code, diff chirurgical rattaché aux tâches, plan `étape → vérif`.
- **v4.7 → v4.8** (2026-12-15) : Mode « dev senior paresseux » (inspiré de Ponytail) : périmètre + impacts avant d'écrire, plus petit changement complet par ordre de réutilisation, correctif à la cause racine après recherche des appelants, raccourcis commentés, garde-fous jamais sacrifiés ; livrable terminé par ce qui est écarté ou non vérifié et les risques.
- **v4.8 → v4.9** (migration Copilot CLI, 2026-12-15) : <!-- claude-only -->aucun changement côté Claude (projection Copilot uniquement).<!-- /claude-only --><!-- copilot-literal `skills: [plan-phase-execution, principes-codage]` ; conventions `.github/instructions/roles/dev.md`. -->
- **v4.9 → v4.10** (outils MCP du projet, 2026-12-17) : <!-- claude-only -->Champ `tools` retiré : l'agent hérite de tous les outils de la session, dont les serveurs MCP déclarés par le projet (AWS, MongoDB Atlas, SonarQube…), sans nom de serveur dans le harnais.<!-- /claude-only --><!-- copilot-literal aucun changement côté Copilot (`tools` fixé dans `scripts/copilot-mapping.psd1`). -->
- **v4.10 → v4.11** (outils d'analyse, 2026-12-18) : « Spécificités projet » → skills optionnels `graphify-usage` / `archify-usage` si l'outil est présent (`graphify-out/`, skill `archify`) ; absent → `Grep`/`Read`, sans installation (ADR 008).
- **v4.11 → v4.12** (agents de revue, 2026-12-18, plan 010) : correctif = faire passer le test rouge de QALvin sans le modifier ; `format-externe`, `performance`, version + CHANGELOG à chaque `feat`/`fix`, check-list `ergonomie` si IHM.
- **v4.12 → v4.13** (guides API et données, 2026-12-18, plan 011) : API fournie (`contrats-api`) et migration de données (`evolution-donnees`, étendre puis contracter, comptage avant / après).
- **v4.13 → v4.14** (paquet Copilot, 2026-12-19) : lien d'historique absolu (CHANGELOG non distribué).

---

## 🟢 QALvin

- **v1.9 → v2.0** : Ajout instruction parallélisation avec /fleet.
- **v2.1 → v2.2** : Déplacement validations QA spécifiques projet vers `.claude/instructions/qa.instructions.md`.
- **v2.2 → v2.3** : Ajout synchronisation obligatoire `.claude/plans/README.md` lors changements statut plan.
- **v2.3 → v2.4** : Extraction procédures Plans d'Action et /fleet en skills partagés (`.claude/skills/`). Section AP réduite aux spécificités QALvin.
- **v2.4 → v2.5** : Alignement sur nouvelle arborescence vrais skills (`.claude/skills/<nom>/SKILL.md`).
- **v2.5 → v2.6** : Ajout interdictions opérations destructives.
- **v2.6 → v2.7** : Ajout règle absolue respect `.copilotignore`.
- **v2.7 → v2.8** : Migration vers Claude Haiku 4.5 pour exécution rapide efficace tests.
- **v2.8 → v3.0** : Ajout instruction globale activation/usage du skill `caveman` et compression des consignes.
- **v3.0 → v3.1** : Suppression instruction globale caveman (déplacée vers skill `caveman-default`, `applyTo: "**"`). Évite chargements multiples par session.
- **v3.1 → v4.0** : Sync depuis OpenCode v4.0. Corps mis à jour. Frontmatter Claude conservé (model, tools). Chemins `.claude/` conservés.
- **v4.0 → v4.1** : Externalisation changelog dans ce fichier. Réduction taille agent ~2KB.
- **v4.1 → v4.2** : Description réduite. Section relations retiree au profit de `.claude/README.md`.
- **v4.2 → v4.3** : Suppression des blocs inline « opérations destructives » + « `.copilotignore` » (couverts par skills `safety-rules` + `copilotignore`, `applyTo: **`).
- **v4.3 → v4.4** : Agent rendu stack-neutre — React/Jest retirés du corps générique au profit de principes de test framework-agnostiques. Concret React/Testing Library conservé en exemples/placeholders dans `qa.instructions.template.md`.
- **v4.4 → v4.5** (AP 005 P2-P5) : Frontmatter natif (`model: sonnet`, `tools: Read, Edit, Write, Bash, Grep, Glob, TodoWrite, Skill`, `skills: [plan-phase-execution]`) ; retrait `applyTo`/`agents`. Intervient après Gate #2, relais DOCly après Gate #3 ; questions via `❓ Questions pour 👤` ; séparateur parasite retiré. P3 : préchargement skill `conventions-qa` (remplace la lecture de `.claude/instructions/qa.instructions.md`), section parallélisation → skill `parallel-guide`. P5 : preuves obligatoires (résultats, couverture vs seuil, détection de régression) + bloc `handoff`.
- **v4.5 → v4.6** (audit des prompts 2026-12-14) : détection de régression prouvée en faussant un mock ou une fixture côté test ; l'ancienne consigne (casser le code de production) contredisait la frontière de rôle de QALvin.
- **v4.6 → v4.7** (audit des prompts du 2026-12-14) : tutoriel de test générique (orienté front) condensé en exigences de test ; preuves avant handoff inchangées.
- **v4.7 → v4.8** (plugin `vzw-agents`, 2026-12-14) : Skills génériques préchargés aussi sous leur nom qualifié `vzw-agents:` (plugin).
- **v4.8 → v4.9** (principes de codage, 2026-12-14) : Skill `principes-codage` préchargé : un test par critère d'acceptation, test qui reproduit le bug, pas de tests spéculatifs.
- **v4.9 → v4.10** (migration Copilot CLI, 2026-12-15) : <!-- claude-only -->aucun changement côté Claude (projection Copilot uniquement).<!-- /claude-only --><!-- copilot-literal `skills: [plan-phase-execution, principes-codage]` ; seuil de couverture lu dans `.github/instructions/roles/qa.md` (ex-skill `conventions-qa`). -->
- **v4.10 → v4.11** (outils MCP du projet, 2026-12-17) : <!-- claude-only -->Champ `tools` retiré : l'agent hérite de tous les outils de la session, dont les serveurs MCP déclarés par le projet (AWS, MongoDB Atlas, SonarQube…), sans nom de serveur dans le harnais.<!-- /claude-only --><!-- copilot-literal aucun changement côté Copilot (`tools` fixé dans `scripts/copilot-mapping.psd1`). -->
- **v4.11 → v4.12** (outils d'analyse, 2026-12-18) : « Spécificités projet » → skills optionnels `graphify-usage` / `archify-usage` si l'outil est présent (`graphify-out/`, skill `archify`) ; absent → `Grep`/`Read`, sans installation (ADR 008).
- **v4.12 → v4.13** (agents de revue, 2026-12-18, plan 010) : intervient avant DEVon pour un correctif (test rouge) ; exemples MÉTis, tests depuis capture, budget de requêtes ; correctif prouvé en réintroduisant le défaut.
- **v4.13 → v4.14** (guides API et données, 2026-12-18, plan 011) : tests de contrat (`contrats-api`) ; migration testée aller-retour et rejeu (`evolution-donnees`).
- **v4.14 → v4.15** (paquet Copilot, 2026-12-19) : lien d'historique absolu (CHANGELOG non distribué).

---

## 🟣 DOCly

- **v2.0 → v2.1** : Migration wiki → `/docs`. Ajout `docs/ARCHITECTURE.md` obligatoire + `docs/adr/`.
- **v2.1 → v2.2** : Ajout règle maintenance `.claude/plans/README.md` (index plans + statut global seulement).
- **v2.2 → v2.3** : Extraction procédures Plans d'Action + /fleet en skills partagés (`.claude/skills/`). Section AP réduite aux spécificités DOCly.
- **v2.3 → v2.4** : Alignement nouvelle arbo vrais skills (`.claude/skills/<nom>/SKILL.md`).
- **v2.4 → v2.5** : Ajout interdictions opérations destructives.
- **v2.5 → v2.6** : Ajout règle absolue respect `.copilotignore`.
- **v2.6 → v2.7** : Migration vers Claude Sonnet 4.6 pour amélioration qualité doc.
- **v2.7 → v3.0** : Ajout instruction globale activation/usage du skill `caveman` et compression des consignes.
- **v3.0 → v3.1** : Suppression instruction globale caveman (déplacée vers skill `caveman-default`, `applyTo: "**"`). Évite chargements multiples par session.
- **v3.1 → v4.0** : Sync depuis OpenCode v4.0. Corps mis à jour. Frontmatter Claude conservé (model, tools). Chemins `.claude/` conservés.
- **v4.0 → v4.1** : Externalisation changelog dans ce fichier. Réduction taille agent ~2KB.
- **v4.1 → v4.2** : Description réduite. Vue transverse centralisee dans `.claude/README.md`.
- **v4.2 → v4.3** : Suppression des blocs inline « opérations destructives » + « `.copilotignore` » (couverts par skills `safety-rules` + `copilotignore`, `applyTo: **`).
- **v4.3 → v4.4** (AP 005 P2-P5) : Frontmatter natif (`model: sonnet`, `tools: Read, Edit, Write, Grep, Glob, Skill`, `skills: [plan-phase-execution, adr-writing]`) ; retrait `applyTo`/`agents`. Intervient après Gate #3 ; questions via `❓ Questions pour 👤`. P3 : préchargement skill `conventions-doc` (remplace la lecture de `.claude/instructions/doc.instructions.md`), section parallélisation → skill `parallel-guide`. P5 : bloc `handoff` ; exception : rédaction ADR `Proposée` entre Gate #0 et Gate #1.
- **v4.4 → v4.5** (audit des prompts 2026-12-14) : exemples de code vérifiés contre le code (DOCly n'exécute rien) ; ambiguïtés remontées via `❓ Questions pour 👤` ; contenu ADR reçu de MAINa (skill `adr-writing` aligné).
- **v4.5 → v4.6** (audit des prompts du 2026-12-14) : méthodologie, double checklist et cas génériques condensés en priorité, exigences et sortie.
- **v4.6 → v4.7** (plugin `vzw-agents`, 2026-12-14) : Skills génériques préchargés aussi sous leur nom qualifié `vzw-agents:` (plugin).
- **v4.7 → v4.8** (migration Copilot CLI, 2026-12-15) : <!-- claude-only -->aucun changement côté Claude (projection Copilot uniquement).<!-- /claude-only --><!-- copilot-literal `skills: [plan-phase-execution, adr-writing]` ; conventions `.github/instructions/roles/doc.md`. -->
- **v4.8 → v4.9** (outils d'analyse, 2026-12-18) : « Spécificités projet » → skills optionnels `graphify-usage` / `archify-usage` si l'outil est présent (`graphify-out/`, skill `archify`) ; absent → `Grep`/`Read`, sans installation (ADR 008).
- **v4.9 → v4.10** (agents de revue, 2026-12-18, plan 010) : modèle `haiku` ; relecture CHANGELOG / journal des nouveautés (`versions-et-nouveautes`) ; mise à jour des conventions changées par 👤.
- **v4.10 → v4.11** (paquet Copilot, 2026-12-19) : lien d'historique absolu (CHANGELOG non distribué).

---

## 🟡 UXia

- **v1.0** (agents de revue, 2026-12-18, plan 010) : création, d'après le fork (base MAINa v1.4) — parcours et écrans au cadrage, revue dans l'application lancée (largeurs, thèmes, mesures), constats classés, aucune écriture (hook) ; conventions `conventions-ux`, skill `ergonomie`, commande `/uxia`.
- **v1.0 → v1.1** (paquet Copilot, 2026-12-19) : lien d'historique absolu (CHANGELOG non distribué) ; Copilot : lecture seule par consigne (aucun hook n'y bloque ses écritures).

---

## 🔴 VIGIe

- **v1.0** (agents de revue, 2026-12-18, plan 010) : création, d'après le fork — revue sécurité / confidentialité du diff avant Gate #2 (7 points de contrôle), constats avec `fichier:ligne` et scénario, aucune écriture (hook) ; conventions `conventions-securite`, commande `/vigie`.
- **v1.0 → v1.1** (guides API et données, 2026-12-18, plan 011) : point 7 « migration de données privées » (`evolution-donnees` § 5, `contrats-api` § 2) ; dépendances deviennent le point 8.
- **v1.1 → v1.2** (paquet Copilot, 2026-12-19) : lien d'historique absolu (CHANGELOG non distribué) ; Copilot : lecture seule par consigne (aucun hook n'y bloque ses écritures).

---

## 🟤 METis

- **v1.0** (agents de revue, 2026-12-18, plan 010) : création (🟤 MÉTis), d'après le fork — règles métier citées avec source, exemples d'acceptation chiffrés au cadrage, vérification des tests avant Gate #3, aucune écriture (hook) ; conventions `conventions-metier`, commande `/metis`.
- **v1.0 → v1.1** (paquet Copilot, 2026-12-19) : lien d'historique absolu (CHANGELOG non distribué) ; Copilot : lecture seule par consigne (aucun hook n'y bloque ses écritures).
