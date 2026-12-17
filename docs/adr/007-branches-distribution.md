# ADR 007 — Branches de distribution générées et version par release

> **Template** : À partir de `docs/adr/ADR-TEMPLATE.md`.

---

**Date :** 2026-12-17
**Statut :** Acceptée pour `dist/claude` (Gate #1, 2026-12-17) ; Proposée pour le plugin Copilot `dist/copilot`
**Décideurs :** 👤 Développeur humain
**Amende :** [ADR 006](006-distribution-plugin.md) (racine du dépôt = racine du plugin ; pas de `version`)

---

## Contexte

Le plugin `prisme@vzwingma` pointe sur la racine de `main-ai` : il embarque les fichiers Copilot (`.github/`),
les scripts et les tests, inutiles à Claude. Sans champ `version`, claude.ai affiche un compteur interne (« v1 »)
et chaque commit est une version. Le 👤 veut un contenu limité à chaque outil, des branches non modifiables à la
main, et un numéro de version piloté par les releases.

---

## Décision

**Nous avons décidé de** générer deux branches, `dist/claude` (plugin Claude) et `dist/copilot` (plugin
GitHub Copilot CLI, servi par une marketplace distincte `.github/plugin/marketplace.json`), écrites uniquement par une GitHub Action déclenchée par une release `vX.Y.Z`, qui injecte
`X.Y.Z` dans `plugin.json`. La marketplace reste sur `main-ai` et pointe vers
`{ "source": "github", "repo": "vzwingma/prisme", "ref": "dist/claude" }`. Les branches `dist/*` sont
protégées par un ruleset, contourné seulement par la deploy key de l'Action.

---

## Alternatives Considérées

### Option B : Racine du plugin = sous-dossier `.claude/`

- Avantages : ni branche ni Action.
- Inconvénients : déplacer les modèles `docs/`, réécrire `hooks.json`, `guard.sh`, les skills ; `CLAUDE.md` et
  `settings.json` du dépôt transverse partiraient dans le plugin.
- Raison du rejet : coût et risque de régression supérieurs.

### Option C : Statu quo (dépôt complet)

- Avantages : rien à faire.
- Inconvénients : fichiers Copilot et outillage dans chaque installation.
- Raison du rejet : demande explicite du 👤.

---

## Conséquences

### Positives
- Plugin réduit aux fichiers Claude ; mêmes chemins qu'aujourd'hui.
- Livraison explicite par release ; version lisible (`0.9.0`, puis `1.0.0` avec UXia, VIGIe, MÉTis).
- Projets consommateurs inchangés (ils déclarent la marketplace, pas la branche).

### Négatives / Risques
- Un push sur `main-ai` n'est plus livré sans release.
- Avec `version` fixé, une installation CLI ne se met à jour que si le numéro change (claude.ai suit son propre
  numéro de version synchronisé).
- Une deploy key et un ruleset à créer par le 👤 (réglages du dépôt).

---

## Références

- Plan d'Action : [`docs/plans/008_branches-distribution.plan.md`](../plans/008_branches-distribution.plan.md)
- https://code.claude.com/docs/en/plugins/loading.md (versions et mises à jour)
- https://code.claude.com/docs/en/plugin-marketplaces (sources `github` + `ref`)
