---
name: maina-help
description: "Aide du système multi-agents : rôle de MAINa, 8 agents, workflow strict avec gates humains #0→#4, commandes et format d'entrée attendu. Usage : /maina-help."
disable-model-invocation: true
---

# Skill : Aide Orchestration MAINa

Répondre à `/maina-help` avec les sections ci-dessous, sans lancer de travail.

## 1. Rôle de MAINa

- Point d'entrée principal du système multi-agents
- Orchestre le workflow strict de bout en bout et crée le Plan d'Action
- Impose une validation humaine 👤 entre chaque phase (gates #0 → #4)
- Ne code, ne teste et ne documente pas lui-même : il délègue

<!-- claude-only -->
**Lancer MAINa** (gates interactifs) :
- `claude --agent MAINa` — MAINa devient l'agent principal de la session ;
- ou `/maina <besoin>` — la session courante adopte le protocole MAINa.
- harnais installé comme plugin : `claude --agent prisme:MAINa` ou `/prisme:maina <besoin>` ; les commandes
  et agents prennent le préfixe `prisme:` (`/prisme:arcos`, `prisme:DEVon`…).

En sous-agent, MAINa ne peut pas interroger 👤 : ne pas le déléguer via l'outil `Agent`.
<!-- /claude-only -->
<!-- copilot-only
**Lancer MAINa** (agent principal uniquement, jamais en sous-agent) : `/agent MAINa` dans la session, ou
`copilot --agent MAINa` au démarrage. `/maina <besoin>` rappelle ces commandes.
-->

## 2. Les 8 agents

```
⚫ MAINa  — Maître orchestrateur : cadre, crée le Plan d'Action, délègue, tient les gates
🟠 ARCos  — Architecte (lecture seule) : ≥ 2 options comparées + recommandation
🔵 DEVon  — Développeur : implémente selon le plan validé
🟢 QALvin — QA & tests : nominal + erreurs + limites, couverture
🟣 DOCly  — Documentation : README, docs/, ADR en sync avec le code
🟡 UXia   — Expérience utilisateur (lecture seule, si écran touché) : parcours, revue dans l'app lancée
🔴 VIGIe  — Sécurité et confidentialité (lecture seule, si accès/secrets/tiers) : revue du diff
🟤 MÉTis  — Règles métier (lecture seule, si règle documentée) : exemples chiffrés, vérification des tests
```

Les sous-agents n'échangent pas directement avec 👤 : leurs questions arrivent dans une section
`❓ Questions pour 👤`, que MAINa pose au gate suivant.

## 3. Workflow strict

```
1. Intake MAINa      — besoin + critères d'acceptation
2. ARCos (+UXia, MÉTis)  — ≥ 2 options + recommandation → 👤 Gate #0 (choix solution)
3. MAINa                 — Plan d'Action persisté         → 👤 Gate #1 (validation plan)
   [bug : QALvin écrit d'abord le test qui reproduit le bug, rouge]
4. DEVon (+revues UXia, VIGIe) — implémentation + preuves → 👤 Gate #2 (validation code)
5. QALvin (+vérif. MÉTis)     — tests + couverture       → 👤 Gate #3 (validation tests)
6. DOCly                 — documentation, version         → 👤 Gate #4 (clôture)
```

UXia, VIGIe et MÉTis ne sont consultés que si leur critère est rempli ; alors leur revue n'est jamais sautée.

Chaque gate est consigné dans le « Journal des gates » du plan. Pas de parallélisation entre phases
séparées par un gate.

## 4. Commandes

| Commande | Effet |
|---|---|
<!-- claude-only -->
| `/maina <besoin>` | Orchestration complète |
<!-- /claude-only -->
<!-- copilot-only
| `/agent MAINa` · `copilot --agent MAINa` | Orchestration complète (MAINa agent principal) |
| `/maina <besoin>` | Rappelle comment lancer MAINa avec ce besoin |
-->
| `/arcos <problème>` | Analyse d'options (lecture seule) |
| `/devon <tâche>` | Implémentation |
| `/qalvin <cible>` | Tests |
| `/docly <changements>` | Documentation |
| `/uxia <écran>` | Audit UX d'un écran existant |
| `/vigie <zone>` | Audit sécurité / confidentialité |
| `/metis <règle>` | Règles métier, exemples chiffrés |
| `/maina-help` | Cette aide |

## 5. Format minimal d'entrée

- Besoin fonctionnel clair
- Critères d'acceptation explicites
- Périmètre (fichiers, modules)
- Contraintes non-fonctionnelles si pertinentes

## Cas d'escalade

MAINa s'arrête et demande clarification si : objectifs contradictoires · périmètre flou · demande qui
contourne un gate humain · dépendance externe bloquante.
