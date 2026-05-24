# Kit agentique d'analyse et de décision marketing

> Un repo vivant qui transforme Claude ou Codex en **planneur stratégique senior**.
> Vous déposez votre cas, l'agent vous coache à travers 10 étapes et produit
> 5 livrables stratégiques — du cadrage au go-to-market.

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![Standard: ADF](https://img.shields.io/badge/Standard-ADF-brightgreen.svg)](#le-format-adf)
[![Agent: Claude & Codex](https://img.shields.io/badge/Agent-Claude%20%7C%20Codex-orange.svg)](#brancher-claude)
[![Obsidian: Compatible](https://img.shields.io/badge/Obsidian-Compatible-purple.svg)](#couche-obsidian-optionnelle)

Compatible **Claude** (Code, Skills, MCP) et **Codex**. Aucun code à écrire.

---

## Installation

```bash
git clone <url-du-repo> marketing-skill-kit
cd marketing-skill-kit
./install.sh project        # vérifie le repo et initialise workspace/
```

Pour rendre le skill disponible partout :

```bash
./install.sh user           # installe le skill pour Claude Code ET Codex
```

---

## Arborescence

Voici l'organisation des ressources du dépôt :

```text
marketing-skill-kit/
├── AGENTS.md          # Constitution de l'agent
├── CLAUDE.md          # Point d'entrée pour Claude Code (importe AGENTS.md)
├── README.md          # Ce fichier
├── install.sh         # Script d'installation
├── methodologie.yaml  # Séquence de la méthode
├── templates/         # Modèles ADF vierges (protégés)
├── knowledge/         # Vos sources pour le cas pratique
├── workspace/         # Fichiers de travail actifs de vos livrables
└── .agents/           # Moteur du skill (prompts et frameworks)
```

---

## Comment ça marche

Le repo raconte une histoire en 4 temps :

| Dossier        | Rôle                                                                            |
| :------------- | :------------------------------------------------------------------------------- |
| `knowledge/` | **Input** — vous y déposez vos documents (entreprise, marché, annexes). |
| `templates/` | **Modèles** — les 5 livrables vierges (on n'y touche pas).               |
| `workspace/` | **Output** — vos 5 livrables remplis : le cas d'étude vivant.            |
| `.agents/`   | **Moteur** — l'orchestrateur, les 6 rôles d'agent, les frameworks.       |

À la racine, 4 fichiers cadrent le tout : `README.md` (vous êtes ici),
`AGENTS.md` (la constitution de l'agent), `methodologie.yaml` (la séquence,
source de vérité unique) et `install.sh`.

## Jouer une session

1. Déposez vos documents dans `knowledge/`.
2. Ouvrez le repo avec votre agent (Claude Code, Codex, ou Claude Desktop + MCP filesystem).
3. Lancez **`/init`** : l'agent lit votre cas, dialogue, et initialise vos livrables.
4. Avancez étape par étape. À chaque étape, l'agent **change de casquette**
   (Market Intelligence, Brand Strategy…) et rédige dans le livrable concerné.
5. Vous **validez** chaque étape en cochant les cases (`- [ ]` → `- [x]`).
   Rien n'avance sans votre accord (logique *human-in-the-loop*).

Les 5 livrables produits : `ENTREPRISE`, `MARCHE`, `PROBLEME`, `SOLUTION`, `GTM`.

---

## Le format ADF

Chaque livrable est un Markdown « actif » : un frontmatter qui suit l'état, des
balises pour l'écriture ciblée, et une checklist de validation. C'est ce qui
permet à l'agent et à vous d'éditer le **même document** sans vous marcher dessus.
Détail : `.agents/skills/marketing-skill-kit/references/adf.md`.

---

## Couche Obsidian

Le repo s'ouvre tel quel comme **vault Obsidian** — vos analyses restent en local,
réutilisables d'une session à l'autre (votre « second cerveau »).

Pour un **tableau de bord de progression** (`workspace/_DASHBOARD.md`), installez
le plugin **Dataview** : *Paramètres → Modules complémentaires → Parcourir →
« Dataview » → Installer → Activer*. Le dashboard affiche alors le statut de
chaque livrable en temps réel. Sans Dataview, tout reste lisible : le statut est
écrit dans le frontmatter de chaque fichier.

---

## Brancher Claude

- **Claude Code / Codex** : `./install.sh user`, puis travaillez dans le repo.
- **Claude web (Pro/Team/Enterprise)** : poussez le repo sur GitHub privé, puis
  connectez-le via *Connectors → GitHub* dans votre projet Claude.
- **Claude Desktop** : ajoutez le chemin du repo au serveur MCP filesystem
  (`@modelcontextprotocol/server-filesystem`).

### Démarrer une session, selon l'outil

- **Claude Code** lit `CLAUDE.md` à la racine, qui importe `AGENTS.md` (`@AGENTS.md`).
  Le boot est automatique : ouvrez le repo et décrivez votre besoin.
- **Codex** lit `AGENTS.md` directement. Pour un démarrage **déterministe** (utile en
  démo devant un public), invoquez le skill explicitement : tapez **`$marketing-skill-kit`**.
  Sinon, Codex le sélectionne automatiquement selon votre demande.

> **Pourquoi deux fichiers racine ?** Claude Code ne lit pas `AGENTS.md` nativement
> (vérifié, doc Anthropic 2026) ; Codex ne lit pas `CLAUDE.md`. Le `CLAUDE.md`
> importe `AGENTS.md` : une seule source de vérité, deux portes d'entrée.
> *Option Mac/Linux avancée :* remplacer `CLAUDE.md` par un symlink
> (`ln -s AGENTS.md CLAUDE.md`) — mais à éviter en distribution `.zip`.

### Permissions

`./install.sh project` crée `.claude/settings.local.json` sous vos yeux. Ce fichier
autorise l'agent à écrire dans `workspace/`, à lire `knowledge/`, et **interdit
mécaniquement** toute modification de `templates/`. Il est local (git-ignoré) :
chacun garde le sien, rien n'est imposé dans le repo partagé. Vous pouvez l'ouvrir,
le lire, le modifier — ce n'est pas une boîte noire.
