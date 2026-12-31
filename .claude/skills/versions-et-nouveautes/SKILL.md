---
name: versions-et-nouveautes
description: "Version de l'application (SemVer ou numéro de CI), CHANGELOG pour les développeurs et, si le projet l'active, journal des nouveautés pour les utilisateurs (JSON, une entrée par version, public tous/admin/aucun, test bloquant). Appliqué par 🔵 DEVon, vérifié par 🟢 QALvin, relu par 🟣 DOCly, contrôlé par ⚫ MAINa au Gate #4."
user-invocable: false
---

# Skill : Versions et nouveautés

> Un CHANGELOG est écrit pour des développeurs, et beaucoup de versions n'ont aucun effet visible : le reformuler
> après coup pour les utilisateurs donne un texte instable qui oublie des nouveautés. Un journal écrit pour les
> utilisateurs, une entrée par version, tenu dans la PR qui publie la version, règle le problème à la racine.

## Ce que le projet fixe (`conventions-orchestrator` § « Versions »)

- **Source de la version** : fichier et propriété (ex. manifeste de paquet, fichier de build), ou numéro
  **automatique** posé par la CI.
- **Chemin du CHANGELOG** (en général `CHANGELOG.md` à la racine). C'est celui **du projet**, distinct de l'historique
  des agents PRisMe, qui reste dans le dépôt vzwingma/prisme et n'est pas livré : un `.claude/CHANGELOG.md` laissé par
  une ancienne installation ne sert pas de CHANGELOG du projet.
- **Journal des nouveautés** : activé ou non ; si oui, chemin, ce qui le lit (page « Nouveautés », annonces…) et
  test de cohérence qui le protège.

Règles 1 et 2 : **toujours**. Règles 3 à 6 : seulement si le journal est activé ; l'activer passe par un Plan
d'Action (format, lecture, test, reprise de l'historique).

## Règles

### 1. Version

- **SemVer** quand la version est tenue à la main : `fix` → correctif (x.y.**z**), `feat` → mineure (x.**y**.0),
  changement cassant → majeure. Toute PR `feat` ou `fix` incrémente la version ; une PR de documentation, de tests
  ou d'outillage seuls ne l'incrémente pas.
- **Version automatique** (CI) : rien à incrémenter à la main ; l'entrée se rédige sous une date.
- La version déployée est visible dans l'application (pied de page, menu, écran d'administration) : c'est elle
  qu'un utilisateur cite quand il signale un problème.

### 2. CHANGELOG : pour les développeurs

- Une entrée par version, dans la PR qui la publie : `Ajouté`, `Modifié`, `Corrigé`, `Retiré`, à la manière de
  [Keep a Changelog](https://keepachangelog.com/fr/1.1.0/).
- Langage technique permis (classes, endpoints, migrations, numéros de plan).

### 3. Journal des nouveautés : pour les utilisateurs (si activé)

Un fichier **JSON**, une entrée par version publiée, la plus récente en tête :

```json
{
  "entrees": [
    { "version": "1.4.0", "date": "2026-11-28", "public": "tous",
      "lignes": ["Remplacez un élément d'une liste en un clic."] },
    { "version": "1.3.1", "date": "2026-11-20", "public": "aucun", "lignes": [] }
  ]
}
```

- **`public`** : `tous` (visible de tous) ; `admin` (fonction d'administration) ; `aucun` (changement invisible :
  technique, CI, dépendances ; `lignes` vide).
- **JSON plutôt que Markdown** : une CI qui ignore `**.md` ne testerait ni ne déploierait une correction de texte.
- **Plusieurs dépôts** (API + interface) : même format, fusion par date à l'affichage ; une fonction transverse est
  décrite **dans le dépôt qui la rend visible**, l'autre met `aucun`.
- **Fichier servi tel quel** = lisible par tout visiteur, entrées `admin` comprises : aucun détail interne.

### 4. Consigne de rédaction

- 1 à 5 lignes par entrée `tous` ou `admin`, 200 caractères au plus par ligne.
- Ce que l'utilisateur **voit ou peut faire maintenant**, pas ce qui a été codé ; deuxième personne ou impersonnel.
- Ni jargon ni référence interne (numéro de plan, ADR, chemin d'API, numéro de version dans le texte).
- Un correctif s'écrit par son effet, pas par sa cause.
- Doute entre `tous` et `aucun` : l'utilisateur le remarquerait-il sans qu'on le lui dise ?

### 5. Contrôle : un test bloquant

Dans le framework de test du projet, exécuté par la CI des PR :
- la **première entrée porte la version courante** ;
- versions et dates valides, ordre décroissant, `public` parmi `tous` / `admin` / `aucun` ;
- `tous` / `admin` : 1 à 5 lignes de 200 caractères au plus ; `aucun` : aucune ligne ;
- aucune ligne ne contient de référence interne (motifs fixés par le projet).

Le test se prouve une fois **en réintroduisant le défaut** (version incrémentée sans entrée : il doit échouer).

### 6. Qui fait quoi

- **🔵 DEVon** : dans toute PR `feat` / `fix`, incrémente la version, ajoute l'entrée du CHANGELOG (et celle du
  journal, même `aucun`).
- **🟢 QALvin** : vérifie que le test de cohérence passe ; à la création du journal, écrit ce test et le prouve.
- **🟣 DOCly** : relit les lignes du journal (règle 4) et le classement `public` ; corrige le CHANGELOG s'il ne
  décrit pas le code réel.
- **⚫ MAINa** : au Gate #4, vérifie version, CHANGELOG (et journal) présents et cohérents ; le 👤 valide le texte
  des entrées `tous` et `admin`.

## Anti-patterns

- Reformuler les CHANGELOG techniques par une IA pour les utilisateurs.
- Journal en Markdown dans un dépôt dont la CI ignore `**.md`.
- Entrée bâclée pour faire passer le test (« Améliorations diverses ») : préférer `aucun`.
- Décrire la même fonction dans deux dépôts.
