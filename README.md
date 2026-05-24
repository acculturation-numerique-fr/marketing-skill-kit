# Kit agentique d'analyse et de décision marketing

> Un repo vivant qui transforme Claude ou Codex en **planneur stratégique senior**.
> Vous déposez votre cas, l'agent vous coache à travers 10 étapes et produit
> 5 livrables stratégiques — du cadrage au go-to-market.

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![Standard: ADF](https://img.shields.io/badge/Standard-ADF-brightgreen.svg)](AGENTS.md)
[![Agent: Claude & Codex](https://img.shields.io/badge/Agent-Claude%20%7C%20Codex-orange.svg)](#démarrer-un-projet)
[![Obsidian: Compatible](https://img.shields.io/badge/Obsidian-Compatible-purple.svg)](#dashboard-obsidian-id)

---

## Arborescence du projet

**1. Structure racine**
```text
marketing-skill-kit/
├── AGENTS.md          # Constitution de l'agent
├── CLAUDE.md          # Point d'entrée pour Claude Code (importe AGENTS.md)
├── README.md          # Ce fichier
├── install.sh         # Script d'installation
├── methode.yaml       # Séquence de la méthode (Source de vérité)
├── templates/         # Modèles ADF vierges (protégés)
├── knowledge/         # Vos sources pour le cas pratique
├── workspace/         # Fichiers de travail actifs de vos livrables
└── .agents/           # Moteur du skill (orchestrateur et subagents)
```

**2. Architecture Agentique**
```text
.agents/skills/marketing-skill-kit/
├── SKILL.md                          # Orchestrateur (pilote les étapes)
└── subagents/                        # Les 7 experts mobilisés à la demande
    ├── brand-strategy/
    │   ├── SKILL.md                  # Comportement (Prompt Système XML)
    │   └── methode.yaml              # Données expertes (Frameworks)
    ├── campaign-planner/
    ├── content-factory/
    ├── customer-journey/
    ├── lifecycle-manager/
    ├── market-intelligence/
    └── workshop-facilitator/
```

---

## Comment ça marche

| Dossier                   | Rôle & Pipeline de données                                                                   |
| :------------------------ | :--------------------------------------------------------------------------------------------- |
| [`knowledge/`](knowledge/) | **Input** — Vous y déposez vos documents de départ (chiffres, marché, notes brutes). |
| [`templates/`](templates/) | **Modèles** — Les 5 livrables vierges au format ADF. Protégés en écriture.          |
| [`workspace/`](workspace/) | **Output** — Vos 5 livrables stratégiques co-développés avec l'agent.                |
| [`.agents/`](.agents/)     | **Moteur** — L'orchestrateur de la méthodologie et les configurations d'agents.        |
---

## Flux de données


```mermaid
graph LR
    subgraph Input
        K["knowledge/"]
        T["templates/"]
    end

    subgraph Moteur
        S[".agents/"]
        A(("Agent IA"))
    end

    subgraph Output
        W["workspace/"]
    end

    K --> A
    T --> A
    S -.-> A
    A ==> W
```

---

## Démarrer un projet

1. **Cloner et initialiser le dépôt** :
   Téléchargez le projet et préparez l'environnement (cela prépare le dépôt et génère les permissions locales de sécurité).
   ```bash
   git clone https://github.com/RomeoCavazza/marketing-skill-kit mon-projet-marketing
   cd mon-projet-marketing
   ./install.sh project
   ```
2. **Préparer votre contexte** : Déposez vos documents bruts (chiffres, marché, notes) dans [`knowledge/`](knowledge/).
3. **Connecter l'agent IA** : Ouvrez le dépôt avec l'outil de votre choix :
   - **Claude Code / Codex** : exécutez `./install.sh user` (une seule fois pour installer le skill globalement sur votre machine), puis lancez l'outil dans le repo.
   - **Claude web (Pro/Team/Enterprise)** : poussez le repo sur GitHub privé, puis connectez-le via *Connectors*.
   - **Claude Desktop** : ajoutez le chemin du repo au serveur MCP (`@modelcontextprotocol/server-filesystem`).
4. **Démarrer la session** :
   - **Claude Code** lit [`CLAUDE.md`](CLAUDE.md) (qui importe [`AGENTS.md`](AGENTS.md)). Ouvrez le repo et décrivez votre besoin (boot automatique).
   - **Codex** lit [`AGENTS.md`](AGENTS.md) directement. Tapez **`$marketing-skill-kit`** pour forcer l'exécution.
5. **Cadrer avec l'agent** : Lancez la commande **`/init`** dans le chat. L'agent analyse votre contexte (`knowledge/`), initialise les livrables dans `workspace/`, puis démarre le travail.
6. **Avancer et valider** : L'agent applique le framework requis et rédige de manière ciblée. Vous débloquez la suite en validant manuellement chaque étape (cases `- [ ]` → `- [x]`).

> **Pourquoi deux fichiers racine ?** Claude Code ne lit pas [`AGENTS.md`](AGENTS.md) nativement (doc 2026) et Codex ne lit pas [`CLAUDE.md`](CLAUDE.md). Le [`CLAUDE.md`](CLAUDE.md) sert donc de pont (`@AGENTS.md`) pour garantir une source de vérité unique. L'option de symlink (`ln -s AGENTS.md CLAUDE.md`) est possible sur Mac/Linux, mais évitée ici pour garantir la compatibilité des `.zip`.

---

## Principes d'ingénierie

### Orchestration as Code

Piloté par [`methode.yaml`](methode.yaml), le framework contraint l'IA à travers une logique déclarative. Il séquence 10 étapes strictes où l'agent adopte un rôle précis, avec des instructions systémiques et des permissions spécifiques. Cela garantit une exécution prévisible et évite la dérive conversationnelle.

Le kit propose deux niveaux de profondeur méthodologique (déclarés dans [`methode.yaml`](methode.yaml)) :
- **`standard`** (par défaut) : parcours court, orienté exécution et pédagogie.
- **`approfondi`** (optionnel) : ajoute des analyses avancées (ex. Ansoff, AHP simplifié, Delphi léger, Monte Carlo simplifié) sur certaines étapes, sans changer la séquence des 10 étapes.

Commandes disponibles :
- `/mode standard`
- `/mode approfondi`

Le kit applique une séparation claire des responsabilités :
- [`methode.yaml`](methode.yaml) (racine) = **séquence canonique** (10 étapes, 5 livrables, mapping des rôles).
- [`.agents/skills/marketing-skill-kit/SKILL.md`](.agents/skills/marketing-skill-kit/SKILL.md) = **logique d'orchestration**.
- `subagents/*/SKILL.md` = **comportement de chaque expert**.
- `subagents/*/methode.yaml` = **frameworks/playbooks détaillés de chaque subagent** (et pas uniquement `brand-strategy`).

Qui décide quoi :

```mermaid
flowchart TD
    U[Utilisateur] --> O[Orchestrateur\nSKILL.md racine]
    O --> M[methode.yaml racine\nordre des etapes + livrables]
    O --> S1[Subagent A\nSKILL.md + methode.yaml]
    O --> S2[Subagent B\nSKILL.md + methode.yaml]
    O --> S3[Subagent N\nSKILL.md + methode.yaml]
    S1 --> W[workspace/*.md]
    S2 --> W
    S3 --> W
    O --> V[Validation HITL\nchecklists]
```

### Édition ciblée (Format ADF)

Le format **ADF** (détail dans [`AGENTS.md`](AGENTS.md)) fonctionne comme une API d'écriture. L'agent utilise des balises pseudo-XML (ex. `<identite>`) pour cibler ses modifications, à la manière d'une mutation locale ou d'un patch Git. Cette méthode évite la réécriture complète du fichier, optimise drastiquement la consommation de tokens et préserve l'intégrité de vos notes personnelles.

Exemple d'édition ciblée :

```xml
<!-- AVANT -->
<identite>
[Renseignez ici le nom de l'entreprise, son secteur et sa mission principale.]
</identite>

<!-- APRÈS -->
<identite>
Nom : Acme Analytics
Secteur : SaaS B2B (marketing intelligence)
Mission : Aider les équipes marketing à décider plus vite avec des analyses fiables et actionnables.
</identite>
```

### Sandbox de sécurité

Le script [`install.sh`](install.sh) génère un fichier de permissions local ([`.claude/settings.local.json`](.claude/settings.local.json)) qui interdit physiquement à l'IA d'éditer le dossier [`templates/`](templates/). Cette restriction au niveau du système de fichiers prévient toute altération accidentelle des modèles, tout en gardant vos données projet versionnables et séparées.

Commandes utiles :

```bash
# Vérifie que le repo est complet et génère les permissions locales
./install.sh project

# Installe les skills globalement pour Claude + Codex (machine locale)
./install.sh user

# Variante ciblée Claude seulement
./install.sh claude

# Variante ciblée Codex seulement
./install.sh codex

# Réinitialise workspace/ à partir de templates/ (seed des livrables vierges)
./install.sh reset
```

### Human in the Loop

Les cases de validation (`- [ ]`) agissent comme des variables booléennes de transition conditionnant la progression. Si un crochet reste vide, l'agent bloque logiciellement le passage à l'étape suivante, fonctionnant comme un système de "Merge Gate" (Pull Request). Ce mécanisme impose un alignement continu entre l'utilisateur et la machine. Vos commentaires textuels sont traités en priorité avant toute validation.

### <a id="dashboard-obsidian-id"></a>Dashboard Obsidian

Le projet est pensé pour s'intégrer nativement à **Obsidian**. Le système de fichiers sert de base de données Markdown. En ouvrant le dépôt dans Obsidian, le plugin **Dataview** requête les métadonnées YAML pour compiler un tableau de bord de suivi dynamique en temps réel ([`templates/_DASHBOARD.md`](templates/_DASHBOARD.md)), sans nécessiter la moindre ligne de code front-end. En l'absence d'Obsidian, la structure YAML reste parfaitement lisible.
