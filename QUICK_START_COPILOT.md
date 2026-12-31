# 🚀 Guide Rapide : Utiliser Ce Dépôt de Templates

Bienvenue ! Ce dépôt contient les **templates et agents réutilisables** pour orchestrer le développement avec Copilot.

---

## 🔌 Recommandé : installer le plugin `prisme`

Agents, skills génériques et garde-fou sans copie de fichiers (GitHub Copilot CLI) :

```bash
copilot plugin marketplace add vzwingma/prisme
copilot plugin install prisme@vzwingma
```

Puis lancer `/init-harness` dans le projet (modèles lus dans le dossier du plugin). Détails : `PLUGIN.md` du dépôt
[vzwingma/prisme](https://github.com/vzwingma/prisme). La copie manuelle ci-dessous reste possible.

---

## ⚡ TL;DR — 3 Étapes Rapides

Si vous avez un **nouveau projet** et voulez initialiser Copilot rapidement. Deux parcours :

- **Plugin installé** (recommandé, ci-dessus) : rien à copier, passer directement à l'étape 2️⃣.
- **Sans plugin** (alternative) : copier les fichiers depuis le paquet `.zip` ou un clone du dépôt (étape 1️⃣).

### 1️⃣ Sans plugin : copier les fichiers essentiels

```bash
# Depuis le paquet .zip (ou un clone du dépôt) vers votre projet
cp -r .github/agents .github/skills .github/hooks <votre_projet>/.github/
mkdir -p <votre_projet>/.github/instructions/roles <votre_projet>/docs/adr
cp .github/instructions/roles/*.template.md <votre_projet>/.github/instructions/roles/
cp .github/PLANS.md .github/copilot-instructions.template.md <votre_projet>/.github/
# Modèle d'architecture : depuis le paquet .zip
cp docs/ARCHITECTURE.template.md <votre_projet>/docs/
# … ou depuis un clone de vzwingma/prisme (même modèle, généré sous un autre nom)
cp docs/ARCHITECTURE.copilot.template.md <votre_projet>/docs/ARCHITECTURE.template.md
cp docs/adr/ADR-TEMPLATE.md <votre_projet>/docs/adr/
```

La cible vérifiée est la CLI Copilot (`1.0.128-0`). VS Code et cloud agent sont hors périmètre.
Le garde-fou (fourni par le plugin, ou `.github/hooks/` copié) ne s'active qu'une fois le dossier du projet approuvé
(« trusted ») par Copilot.

### 2️⃣ Initialiser les Instructions

Ouvrir Copilot dans votre projet et lancer :

```
/init-harness
```

✅ Analyse le code, génère `copilot-instructions.md` depuis le template et remplit les conventions par rôle
(nouveau projet ou projet existant).

Pour une mise à jour après évolution du projet :

```
/update-harness
```

### 3️⃣ Valider

Relire les placeholders `[...]` restants signalés par `/init-harness` et les compléter.

✅ Votre projet est prêt ! Commencez à utiliser les agents.

### 🔄 Mettre à jour une installation par copie

Recopier les mêmes fichiers (étape 1️⃣), puis lancer `/update-harness`. L'historique des versions des agents
(`.github/CHANGELOG.md`, et le guide `.github/README.copilot.md`) n'est **pas livré** : il reste dans
le dépôt [vzwingma/prisme](https://github.com/vzwingma/prisme), où les agents le lient. Une copie laissée par une
ancienne installation n'est pas le CHANGELOG du projet (skill `versions-et-nouveautes`) : 👤 décide de la garder ou
de la retirer ; les agents ne la suppriment pas.

---

## 📚 Contenus de Ce Dépôt

### 🤖 Agents (8)
Modèles prêts à l'emploi pour différents rôles :
- **⚫ MAINa** — Orchestration maître du workflow
- **🔵 DEVon** — Implémente le code
- **🟢 QALvin** — Écrit les tests
- **🟠 ARCos** — Analyse les options et conçoit l'architecture (consulté par MAINa)
- **🟣 DOCly** — Maintient la documentation
- **🟡 UXia** — Relit les écrans dans l'application lancée (si un écran change)
- **🔴 VIGIe** — Relit la sécurité et la confidentialité du diff (si accès, secrets, tiers…)
- **🟤 MÉTis** — Garde les règles métier : exemples chiffrés, vérification des tests (si règle documentée)

### 📋 Templates
- **`copilot-instructions.template.md`** — Template générique à customiser
- **`instructions/roles/<rôle>.template.md`** — conventions projet par agent (remplies par `/init-harness` en `<rôle>.md`)
- **`hooks/`** — garde-fou `preToolUse` contre les commandes shell destructives
- **`PLANS.md`** — Guide pour orchestrer le travail multi-phases
- **`/init-harness`, `/update-harness`** — initialisation et mise à jour automatiques

### 📖 Documentation
- **`.github/agents/README.md`** — Guide complet des agents

---

## 🎯 Workflow Typique

Une fois Copilot configuré, voici comment collaborer :

```
1️⃣ Vous décrivez le besoin
   ↓
2️⃣ ⚫ MAINa consulte 🟠 ARCos → ≥2 options + recommandation
   ↓
3️⃣ ✅ Choix de la solution (Gate #0)
   ↓
4️⃣ ⚫ MAINa crée le Plan d'Action → ✅ validation (Gate #1)
   ↓
   (bug : 🟢 QALvin écrit d'abord le test qui le reproduit)
5️⃣ 🔵 DEVon implémente (+ revues 🟡 UXia / 🔴 VIGIe si concernées) → ✅ validation (Gate #2)
   ↓
6️⃣ 🟢 QALvin écrit les tests (+ vérification 🟤 MÉTis si concernée) → ✅ validation (Gate #3)
   ↓
7️⃣ 🟣 DOCly met à jour la doc → ✅ validation (Gate #4)
   ↓
8️⃣ ✅ Clôture de l'initiative
```

> 💡 **Parallélisation** : jamais entre phases séparées par un gate (DOCly attend la validation des tests) ; possible au sein d'une phase quand plusieurs tâches sont indépendantes.

---

## 🧭 Lancer Une Demande Avec MAINa

Pour une demande structurante, utilisez MAINa comme point d'entrée. L'objectif est de cadrer avant d'implémenter, puis de valider chaque gate humain.

### 1️⃣ Activer MAINa

Lancer **MAINa** comme agent principal de session : `copilot --agent MAINa`, ou `/agent MAINa` dans une session
ouverte (MAINa n'est jamais délégué en sous-agent : ses gates exigent un échange direct avec vous). Aide intégrée :
`/maina-help`.

Chaque agent précharge ses skills via le champ `skills:` de son frontmatter ; les autres skills restent
chargées selon pertinence par la CLI.

### 2️⃣ Expliquer la demande

Décrivez le besoin avec le plus de contexte utile possible :

```
👤 "Besoin : [objectif].
Contexte : [code, métier, contrainte technique].
Contraintes : [délais, compatibilité, sécurité, tests].
Livrables attendus : [code, tests, documentation, ADR]."
```

### 3️⃣ Valider l'option recommandée

MAINa consulte ARCos pour comparer plusieurs options. Avant tout plan détaillé, validez le choix de solution proposé.

```
👤 "Je valide l'option 2. Crée le Plan d'Action."
```

### 4️⃣ Valider le Plan d'Action

MAINa produit ensuite le Plan d'Action. Relisez le périmètre, les tâches, les dépendances et les gates.

```
👤 "Plan validé. Tu peux lancer la phase d'implémentation."
```

### 5️⃣ Suivre les phases et gates

Après chaque phase, MAINa vous présente le livrable et ses **preuves** (bloc `handoff` de l'agent), puis
demande une décision `GO` / `AJUSTER` / `STOP`, consignée dans le journal des gates du plan :

- **Gate #2** — code DEVon : build, lint, tests existants verts + revue automatique code et sécurité
- **Gate #3** — tests QALvin : résultats, couverture, détection de régression
- **Gate #4** — documentation DOCly : fichiers mis à jour, ADR `Acceptée`, plan clôturé

`AJUSTER` relance le même agent avec vos retours ; rien n'avance sans `GO`.

L'arrêt de MAINa à chaque gate repose sur ses instructions, pas sur une garantie native de la CLI. Le garde-fou
(plugin ou `.github/hooks/`) refuse les commandes shell destructives ; l'exclusion des chemins (`.copilotignore`) et les
frontières DEVon/QALvin/DOCly restent portées par la prose des agents.

---

## ❓ FAQ

### Q: Comment copier rapidement ce dépôt vers mon projet ?
A: Sans plugin, depuis un clone du dépôt source [vzwingma/prisme](https://github.com/vzwingma/prisme) (depuis le
paquet `.zip`, suivre plutôt l'étape 1️⃣) :
```bash
git clone https://github.com/vzwingma/prisme copilot-templates
mkdir -p mon-projet/.github/
cp -r copilot-templates/.github/{agents,skills,hooks} mon-projet/.github/
cp -r copilot-templates/.github/instructions mon-projet/.github/
cp copilot-templates/.github/{PLANS.md,copilot-instructions.template.md} mon-projet/.github/
mkdir -p mon-projet/docs/adr
# Dans le clone de vzwingma/prisme, le modèle Copilot porte le nom ARCHITECTURE.copilot.template.md
cp copilot-templates/docs/ARCHITECTURE.copilot.template.md mon-projet/docs/ARCHITECTURE.template.md
cp copilot-templates/docs/adr/ADR-TEMPLATE.md mon-projet/docs/adr/
```

### Q: Est-ce que je dois tout copier ?
A: Avec le plugin : rien à copier, `/init-harness` lit les modèles dans le dossier du plugin. Sans plugin, minimum
requis :
- `.github/agents/` (8 agents + README)
- `.github/skills/` (un dossier par skill avec `SKILL.md`)
- `.github/hooks/` (garde-fou)
- `.github/instructions/roles/*.template.md` (8 modèles de conventions : `orchestrator`, `architect`, `dev`, `qa`,
  `doc`, `ux`, `securite`, `metier`, tous exigés par `/init-harness`)
- `.github/copilot-instructions.template.md` (`/init-harness` génère `copilot-instructions.md`)
- `.github/PLANS.md`

### Q: Comment initialiser rapidement ?
A: Une fois les fichiers copiés, exécuter dans votre projet :
```
/init-harness
```

Pour mettre à jour des instructions existantes : `/update-harness`.

### Q: Les agents sont-ils customisables ?
A: Les agents sont **génériques**, la customisation se fait dans deux endroits : `.github/copilot-instructions.md` (contexte global) et les conventions par rôle (`.github/instructions/roles/<rôle>.md`, lues uniquement par l'agent concerné).

### Q: Comment paralléliser les tâches entre agents ?
A: Au sein d'une même phase uniquement, pour des tâches indépendantes (ex: plusieurs composants sans dépendance) — jamais à travers un gate. Voir skill `parallel-guide`.

### Q: Où stocker mes Plans d'Action ?
A: Dans `docs/plans/` — utiliser le format `XXX_<nom>.plan.md`.

### Q: Quelle est la licence ?
A: GPL v3 ou ultérieure (`LICENSE`) : une version modifiée et redistribuée doit rester sous GPL. Les modèles copiés dans vos projets restent libres d'usage, et vos projets ne sont pas concernés (`NOTICE.md`). Ne pas copier `LICENSE` à la racine d'un projet : il y passerait pour la licence du projet.

---

## 📞 Besoin d'Aide ?

1. **Lire** [`.github/agents/README.md`](.github/agents/README.md) — Guide complet des agents
2. **Consulter** [`.github/PLANS.md`](.github/PLANS.md) — Guide des Plans d'Action

---

## ✅ Vérification Rapide

Après configuration, vérifier que :

- [ ] Agents et skills : plugin → fournis par le plugin, rien dans le projet ; copie → `.github/agents/` a 8 agents
  (`*.agent.md`) et `.github/skills/` est présent (dossiers avec `SKILL.md`) ✅
- [ ] Garde-fou listé par `/env` (dossier approuvé) : plugin → fourni par le plugin ; copie →
  `.github/hooks/guard.json` présent dans le projet ✅
- [ ] Conventions par rôle remplies dans `.github/instructions/roles/<rôle>.md` (aucun `[NOM_DU_PROJET]` restant) ✅
- [ ] `.github/copilot-instructions.md` existe et est customisé ✅
- [ ] `.github/PLANS.md` est accessible ✅
- [ ] `/maina-help` répond et `copilot --agent MAINa` démarre ✅
- [ ] `/arcos <question>` et `/devon <tâche>` lancent l'agent et rendent un bloc `handoff` ✅

---

**C'est tout ! Vous êtes prêt à collaborer avec Copilot. 🚀**

Lisez [`.github/agents/README.md`](.github/agents/README.md) pour plus de détails sur chaque agent et skill.

