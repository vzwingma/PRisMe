# 🔌 PRisMe — plugin Claude Code `prisme`

> **PRisMe** : un prisme décompose la demande en couleurs, une par agent (⚫ MAINa, 🟠 ARCos…), et l'équipe peut
> grandir sans changer de nom. Lu « **PR is Me** » : la pull request, c'est moi, l'humain garde la main (gates #0→#4).

Ce dépôt (branche `main-ai`) est aussi un **plugin Claude Code** et une **marketplace** : la marketplace est lue
sur `main-ai`, le plugin est servi depuis la branche générée **`dist/claude`** (fichiers Claude seuls, version de
la dernière release ; voir [Releases](#releases-et-branches-de-distribution)) :

| Élément | Fichier | Nom |
|---|---|---|
| Marketplace | `.claude-plugin/marketplace.json` | `vzwingma` |
| Plugin | `.claude-plugin/plugin.json` | `prisme` |

Le plugin apporte, sans rien copier dans les projets :

- les 8 agents communs : `prisme:MAINa`, `prisme:ARCos`, `prisme:DEVon`, `prisme:QALvin`, `prisme:DOCly`, `prisme:UXia`, `prisme:VIGIe`, `prisme:METis` ;
- les skills génériques (toutes sauf `conventions-*`) : `/prisme:maina`, `/prisme:arcos`, `/prisme:devon`, `/prisme:qalvin`, `/prisme:docly`,
  `/prisme:uxia`, `/prisme:vigie`, `/prisme:metis`,
  `/prisme:maina-help`, `/prisme:init-harness`, `/prisme:update-harness`, plus les procédures préchargées
  (`plan-creation`, `plan-phase-execution`, `gate-protocol`, `parallel-guide`, `adr-writing`,
  `principes-codage`, `format-externe`, `versions-et-nouveautes`), les guides optionnels (`ergonomie`, `performance`,
  `contrats-api`, `evolution-donnees`) et les usages d'outils d'analyse optionnels (`graphify-usage`, `archify-usage`) ;
- le garde-fou `PreToolUse` (`.claude/hooks/hooks.json` → `guard.sh`).

Restent **propres à chaque projet** (créés par `/prisme:init-harness`) : `.claude/CLAUDE.md`, les skills
`conventions-<rôle>`, `docs/ARCHITECTURE.md`, `docs/adr/`, `.claude/PLANS.md` et, si besoin d'adaptation,
`.claude/hooks/role-boundaries.conf` (sinon celui du plugin s'applique).

## Installer sur son poste (tous les dépôts)

```bash
claude plugin marketplace add vzwingma/prisme
claude plugin install prisme@vzwingma
```

Installation en portée utilisateur : le plugin est actif dans tous les dépôts du poste. Mise à jour :
`claude plugin update prisme@vzwingma` (ou activer l'auto-update de la marketplace dans `/plugin`).

## Déclarer le plugin dans un dépôt consommateur

À fusionner dans le `.claude/settings.json` du dépôt :

```json
{
  "extraKnownMarketplaces": {
    "vzwingma": {
      "source": { "source": "github", "repo": "vzwingma/prisme" }
    }
  },
  "enabledPlugins": {
    "prisme@vzwingma": true
  }
}
```

Effet : à l'ouverture du dépôt (dossier approuvé), Claude Code propose la marketplace et active le plugin pour
tout poste qui l'a installé. Une fois par clone : `claude plugin install prisme@vzwingma --scope project`.

## Sessions cloud (claude.ai/code, projets)

Les sessions cloud hébergées par Anthropic **n'ajoutent pas** les marketplaces déclarées dans
`extraKnownMarketplaces` d'un dépôt. Pour le cloud, ajouter la marketplace au compte claude.ai :
[claude.ai/customize/plugins](https://claude.ai/customize/plugins) → **Add** → **Add marketplace** →
`vzwingma/prisme`, puis activer `prisme`. Le plugin est alors synchronisé dans chaque nouvelle session cloud.

## Lancer

- `claude --agent prisme:MAINa` (ou `claude --agent MAINa` s'il n'y a pas d'ambiguïté) ;
- ou `/prisme:maina <besoin>` dans une session ;
- travail ciblé : `/prisme:arcos`, `/prisme:devon`, `/prisme:qalvin`, `/prisme:docly` `<demande>` ;
- audit ciblé : `/prisme:uxia`, `/prisme:vigie`, `/prisme:metis` `<cible>` ;
- première fois dans un dépôt : `/prisme:init-harness`.

## Migrer depuis le dépôt `vzwingma/vzwingma` (déplacé le 2026-12-17)

Le plugin était publié depuis la branche `main-ai` du dépôt `vzwingma/vzwingma`. Il vit désormais dans
[`vzwingma/prisme`](https://github.com/vzwingma/prisme) (branche par défaut `main-ai`). Le nom de la marketplace
(`vzwingma`) et l'identifiant `prisme@vzwingma` ne changent pas ; seule la source de la marketplace change :

```bash
claude plugin marketplace remove vzwingma
claude plugin marketplace add vzwingma/prisme
claude plugin install prisme@vzwingma
```

- `.claude/settings.json` des projets : dans `extraKnownMarketplaces.vzwingma.source`, `"repo": "vzwingma/vzwingma"`
  → `"repo": "vzwingma/prisme"` (et retirer `"ref": "main-ai"`) ;
- cloud : dans [claude.ai/customize/plugins](https://claude.ai/customize/plugins), retirer la marketplace
  `vzwingma/vzwingma` et ajouter `vzwingma/prisme`.

## Migrer depuis `vzw-agents` (renommé le 2026-12-17)

Le plugin s'appelait `vzw-agents`. Sur chaque poste et dans chaque projet consommateur :

```bash
claude plugin uninstall vzw-agents@vzwingma
claude plugin marketplace update vzwingma
claude plugin install prisme@vzwingma
```

- `.claude/settings.json` des projets : `"vzw-agents@vzwingma"` → `"prisme@vzwingma"` dans `enabledPlugins` ;
- commandes et agents : préfixe `/vzw-agents:` → `/prisme:` (`claude --agent prisme:MAINa`) ;
- cloud : dans [claude.ai/customize/plugins](https://claude.ai/customize/plugins), désactiver `vzw-agents` et activer `prisme`.

## Développer le plugin

- Sources : `.claude/agents/`, `.claude/skills/`, `.claude/hooks/` (le manifeste pointe dessus ; les skills
  `conventions-*` sont exclues du plugin). Agent ou skill ajouté : le déclarer dans `.claude-plugin/plugin.json`
  (`check-harness.ps1` échoue sinon).
- Tester sans installer : `claude --plugin-dir <chemin-du-clone>` depuis un autre dépôt.
- Valider : `claude plugin validate .`
- Version : pas de `version` dans le `plugin.json` de `main-ai` ; la release l'écrit dans celui de `dist/claude`.
- Contenu de `dist/claude` : `scripts/dist-items.psd1`. Aperçu local :
  `pwsh scripts/build-dist-branch.ps1 -Target claude -Version 0.0.0 -OutDir <dossier-vide>`.

## Plugin GitHub Copilot CLI

Le même dépôt sert aussi une **marketplace Copilot** (`.github/plugin/marketplace.json`, projetée depuis
`scripts/copilot-assets/plugin/`) : Copilot CLI la lit avant `.claude-plugin/marketplace.json`, Claude Code
ne lit que la sienne. Le plugin Copilot est servi depuis la branche générée **`dist/copilot`** (agents,
skills, garde-fou `.github/hooks/`, modèles ; manifeste `plugin.json` à la racine, source
`scripts/dist/copilot-plugin.json`).

```bash
copilot plugin marketplace add vzwingma/prisme
copilot plugin install prisme@vzwingma
copilot plugin update prisme          # après une release
```

Agents (`MAINa`… sans préfixe) et skills (`/maina`, `/init-harness`…) viennent du plugin ; `/init-harness`
lit ses modèles dans `~/.copilot/installed-plugins/vzwingma/prisme/`. Copilot retient le **premier** agent ou
skill trouvé : un projet qui garde ses copies `.github/agents|skills|hooks` masque le plugin ; les retirer pour
passer au plugin.

## Releases et branches de distribution

Un push sur `main-ai` ne livre rien. Une **release GitHub** `vX.Y.Z` publiée sur `main-ai` déclenche
`.github/workflows/dist-branches.yml`, qui reconstruit `dist/claude` (agents, skills, garde-fou, modèles, sans
`.github/`, `scripts/`, `tests/`) et `dist/copilot` (plugin Copilot CLI) avec `"version": "X.Y.Z"`. Les projets consommateurs ne changent rien : ils
déclarent la marketplace, pas la branche. Resynchro manuelle : **Actions → dist-branches → Run workflow**.

Numérotation : `0.9.0` au départ, `1.0.0` à l'arrivée d'UXia, VIGIe et MÉTis ; une installation par
`claude plugin install` ne se met à jour que si le numéro change (claude.ai suit son propre compteur).

### Mise en place (une fois, réglages du dépôt)

Les branches `dist/*` ne sont modifiables que par l'Action, via une **deploy key** :

1. Générer une clé : `ssh-keygen -t ed25519 -N "" -C "prisme dist-branches" -f prisme-dist`.
2. **Settings → Deploy keys → Add deploy key** : coller `prisme-dist.pub`, cocher **Allow write access**.
3. **Settings → Secrets and variables → Actions → New repository secret** : nom `DIST_DEPLOY_KEY`, valeur =
   contenu de `prisme-dist` (clé privée). Ne pas conserver la clé privée ailleurs.
4. **Settings → Rules → Rulesets → New branch ruleset** : nom `dist`, *Enforcement* **Active**, cible
   *Include by pattern* `dist/*`, règles **Restrict creations**, **Restrict updates**, **Restrict deletions**,
   **Block force pushes** ; *Bypass list* : **Deploy keys** uniquement.
5. Publier la release `v0.9.0` (tag sur `main-ai`) **juste après la fusion** du passage à `dist/claude` : tant
   que la branche n'existe pas, l'installation du plugin échoue.
