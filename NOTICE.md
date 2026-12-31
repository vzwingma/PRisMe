# PRisMe — droits d'auteur, exception et composants tiers

Copyright (C) 2026 Vincent Zwingmann

PRisMe est un logiciel libre : vous pouvez le redistribuer et le modifier selon les termes de la GNU General Public
License publiée par la Free Software Foundation, version 3 ou, à votre choix, toute version ultérieure
(`GPL-3.0-or-later`).

PRisMe est distribué dans l'espoir qu'il sera utile, mais **sans aucune garantie**, pas même la garantie implicite de
qualité marchande ou d'adéquation à un usage particulier. Voir la GNU General Public License pour les détails.

Texte complet : fichier [`LICENSE`](LICENSE), ou <https://www.gnu.org/licenses/>.

---

## Exception pour les modèles

*Permission supplémentaire au titre de l'article 7 de la GNU GPL version 3.*

Les **Modèles** sont les fichiers de PRisMe destinés à être copiés puis remplis dans un projet :

| Contenu | Claude Code | GitHub Copilot |
|---|---|---|
| Instructions du projet | `.claude/CLAUDE.template.md` | `.github/copilot-instructions.template.md` |
| Conventions par rôle | `.claude/skills/conventions-*/` | `.github/instructions/roles/` |
| Guide des plans | `.claude/PLANS.md` | `.github/PLANS.md` |
| Plan, rapport de phase, relais | `.claude/skills/*/templates/` | `.github/skills/*/templates/` |
| Architecture | `docs/ARCHITECTURE.template.md` | `docs/ARCHITECTURE.copilot.template.md`, livré sous le nom `docs/ARCHITECTURE.template.md` |
| ADR | `docs/adr/ADR-TEMPLATE.md` | `docs/adr/ADR-TEMPLATE.md` |
| Réglages et frontières de rôle | `.claude/settings.template.json`, `.claude/hooks/role-boundaries.conf` | sans objet |

En complément de la GNU GPL, le titulaire des droits vous autorise à copier les Modèles dans un projet, à les y
remplir et à les y modifier, puis à utiliser et distribuer les fichiers obtenus avec ce projet **sous les conditions de
votre choix**, sans que la GNU GPL s'applique à ces fichiers ni au projet.

Cette permission ne couvre pas :

- les autres fichiers de PRisMe (agents, autres skills, hooks, scripts), même copiés dans un projet : ils restent sous
  `GPL-3.0-or-later` ;
- la redistribution des Modèles comme partie de PRisMe ou d'un harnais d'agents qui en dérive : ils y restent sous
  `GPL-3.0-or-later`.

Utiliser PRisMe pour développer un projet ne place pas ce projet sous GNU GPL : le code, les tests et les documents
produits avec les agents ne sont pas concernés par sa licence.

---

## Composants tiers

### Karpathy Guidelines (licence MIT)

Le skill `principes-codage` est une adaptation en français de
[andrej-karpathy-skills](https://github.com/multica-ai/andrej-karpathy-skills) (publié à l'origine par `forrestchang`),
distribué sous licence MIT :

> Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated
> documentation files (the "Software"), to deal in the Software without restriction, including without limitation the
> rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the Software, and to permit
> persons to whom the Software is furnished to do so, subject to the following conditions:
>
> The above copyright notice and this permission notice shall be included in all copies or substantial portions of the
> Software.
>
> THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE
> WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR
> COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR
> OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.
