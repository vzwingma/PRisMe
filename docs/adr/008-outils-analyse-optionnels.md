# ADR 008 — Outils d'analyse Graphify et Archify : skills génériques optionnels

> **Template** : À partir de `docs/adr/ADR-TEMPLATE.md`.

---

**Date :** 2026-12-18
**Statut :** Acceptée (Gate #1, 2026-12-18 ; PR #10 fusionnée)
**Décideurs :** 👤 Développeur humain
**Issue :** [#4](https://github.com/vzwingma/prisme/issues/4) · **Plan :** [009](../plans/archive/009_outils-analyse-archify-graphify.plan.md)

---

## Contexte

Deux projets consommateurs utilisent déjà des outils d'analyse avec les agents :
- **Gestion de Budget (serverless)** : skills projet `graphify-usage` et `archify-usage`, invoqués par les 5 agents
  via `conventions-<rôle>` ; config Archify à 9 couches hexagonales, référence « 0 finding » (ADR-013 du projet).
- **Gestion de Budget (IHM)** et **Domotique** : graphe `graphify-out/` et/ou skill `archify` présents, règles
  agents partielles (section `CLAUDE.md`) ou absentes.

Les règles d'usage (quand consulter, commandes, usage par rôle, limites, « carte ≠ vérité », pas de reconstruction
par les sous-agents) sont identiques d'un projet à l'autre ; seules changent les valeurs (couches, god nodes,
langage, chemin de config). Chaque nouveau projet les recopie, avec risque de dérive.

[Graphify](https://github.com/Graphify-Labs/graphify) (CLI Python `graphifyy`, Apache-2.0) et
[Archify](https://github.com/tt-a1i/archify) (skill d'agent + CLI Node ≥ 18, Apache-2.0) s'installent hors du harnais.

---

## Décision

**Nous avons décidé de** livrer dans PRisMe deux skills génériques, `graphify-usage` et `archify-usage`
(`user-invocable: false`), **non préchargés** : chaque agent les invoque seulement si l'outil est présent
(`graphify-out/graph.json`, skill `archify` installé). Les valeurs propres au projet vont dans une nouvelle section
« Outils d'analyse » des templates `conventions-<rôle>`, remplie par `/init-harness`. Les outils restent
**optionnels** : absent → `Grep`/`Read`. Les agents **proposent** au 👤 l'installation d'un outil utile absent, et la
mise à jour d'un graphe ou d'une analyse anciens (ou après une grosse modification) ; aucun ne l'exécute sans décision 👤.

---

## Alternatives Considérées

### Option B : un seul skill « outils d'analyse »
- Moins de fichiers, mais charge Archify quand seul Graphify sert (et inversement) ; détection et limites mêlées.

### Option C : sections dans les templates seulement (`CLAUDE.template.md`, conventions)
- Aucun skill, mais chaque projet réécrit les règles génériques : la dérive actuelle continue.

### Préchargement (`skills:` des agents) plutôt qu'invocation
- Écarté : ~80 lignes par skill dans le contexte de chaque agent, y compris dans les projets sans ces outils.

---

## Conséquences

### Positives
- Règles communes maintenues une fois ; projets réduits aux valeurs propres.
- Projets sans outils inchangés (pas de coût de contexte, comportement générique).
- Revue avant Gate #2 outillée quand les outils existent (`gate-protocol`).

### Négatives / Risques
- Budgets serverless garde des skills projet homonymes : `prisme:graphify-usage` et `graphify-usage` coexistent
  jusqu'à migration (signalée par `/update-harness`, décision 👤 par projet).
- Commandes des outils tiers susceptibles de changer : skills à revoir à chaque version majeure de Graphify/Archify.
- Copilot CLI : chemin global du skill `archify` (`~/.copilot/skills/`) non vérifié en session.

---

## Références

- Issue [#4](https://github.com/vzwingma/prisme/issues/4) ; skills `graphify-usage`, `archify-usage`
- Modèle repris : skills projet de Gestion de Budget serverless (plan 012 / ADR-013 du projet)
