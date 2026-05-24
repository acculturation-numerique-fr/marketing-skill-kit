# AUDIT — Kit agentique d'analyse et de décision marketing

Date : 2026-05-25
Périmètre : `/home/tco/Bureau/projets/agents/marketing-skill-kit`

---

## 1) Scope

Le projet est un **Kit agentique d'analyse et de décision marketing** avec méthode en **10 étapes** et **5 livrables ADF** (`ENTREPRISE`, `MARCHE`, `PROBLEME`, `SOLUTION`, `GTM`) validés en HITL.

### Objectif produit prioritaire

- **Démarrage étudiant en moins de 5 minutes**.
- Priorité d'usage : **navigateur web (cloud)**.
- Alternative robuste : **local-first** (terminal/desktop/IDE) ou **MCP custom**.

---

## 2) Claude

### Claude Code (terminal local)

| Capacité | Statut | Détail |
| --- | --- | --- |
| Édition repo local | ✅ | Excellent pour l'approche ADF et la validation humaine. L'outil lit séquentiellement les fichiers de configuration pour cibler ses écritures dans le dossier de travail. |
| Skills locaux (multi-fichiers) | ✅ | Claude Code gère de façon native les compétences dans ses dossiers dédiés. L'orchestrateur et les sous-agents sont chargés progressivement. |
| Subagents | ⚠️ | Claude Code supporte les subagents via son dossier dédié. **Cependant**, le kit utilise une convention différente et les invoque par lecture directe des fichiers SKILL.md. En pratique, Claude interprète le prompt et lit les fichiers au lieu d'une invocation formelle via l'API. Ça fonctionne mais sans la garantie d'isolation de contexte des vrais subagents Claude Code. |
| MCP local | ✅ | Stable, via la configuration native de serveurs locaux. |
| Remote MCP | ⚠️ | Dépend de la disponibilité du serveur MCP distant et de la configuration réseau. |

### Claude Desktop

| Capacité | Statut | Détail |
| --- | --- | --- |
| Édition repo local | ✅ | Via le système de fichiers MCP. |
| Skills locaux | ✅ | Claude Desktop charge les compétences depuis le dossier utilisateur, via son interface de personnalisation. |
| MCP local | ✅ | Configuration via le fichier dédié. Compatible avec les outils locaux. |
| Remote MCP | ⚠️ | Dépend du réseau, de la sécurité et de la gouvernance. |

### Extensions IDE Claude

| Capacité | Statut | Détail |
| --- | --- | --- |
| Édition repo local | ✅ | Idéal pour des itérations rapides et la gestion des versions. |
| Skills et MCP | ⚠️ | Dépend de la configuration du poste, des droits de l'organisation et de la version de l'extension. |

### Claude Web et Connecteurs

| Capacité | Statut | Détail |
| --- | --- | --- |
| Connecteur GitHub | ⚠️ | Accès au code en **lecture seule**. Pas d'écriture dans le dossier de travail, donc pas de boucle complète avec validation humaine. Utilisable pour du coaching ou de la revue mais pas pour l'exécution agentique. |
| Skills locaux | ⛔ | **Limitation structurelle** : Claude web n'accède pas au système de fichiers local. Les instructions personnalisées d'un projet sont un simple bloc de texte libre. On pourrait importer les fichiers dans un projet, mais il n'y a pas de mécanisme de sous-agent, tout serait chargé à plat dans le contexte. |
| Custom connector | ⚠️ | Peut être ajouté via les paramètres de connecteurs personnalisés. Cette solution nécessite de déployer et maintenir un serveur externe, ce qui reste puissant mais lourd pour un usage non technique. |
| Claude Projects | ⚠️ | **Solution de contournement viable** : créer un projet Claude, importer les fichiers du kit dans la base de connaissances et coller un résumé des instructions. L'utilisateur lance l'initialisation pour démarrer. On perd cependant la validation humaine par cases à cocher au profit d'une validation dans le chat, sans véritables sous-agents. |

### Claude Code Web

| Capacité | Statut | Détail |
| --- | --- | --- |
| Repo cloud | ⚠️ | Session dans une machine virtuelle Anthropic isolée. Requiert de cloner le dépôt dans la machine via GitHub. Les compétences et la méthode sont disponibles. Dépend de la persistance d'état entre les sessions et de la disponibilité du service. |

---

## 3) Codex

### Codex CLI

| Capacité | Statut | Détail |
| --- | --- | --- |
| Édition repo local | ✅ | Codex lit sa configuration à la racine. Édition de fichiers Markdown en natif. |
| Skills locaux | ✅ | Codex supporte les compétences de projet et globales via une convention d'invocation explicite. |
| Configuration globale | ✅ | L'outil fusionne les instructions de manière hiérarchique (projet et global). |
| Métadonnées | ✅ | Les métadonnées d'interface sont présentes, activant l'invocation implicite. |
| MCP local | ⚠️ | Support MCP réel mais moins mature que l'écosystème Claude. Variable selon la version. |
| Remote MCP | ⚠️ | Selon l'installation et la gouvernance. |

### Codex App Desktop

| Capacité | Statut | Détail |
| --- | --- | --- |
| Repo local | ✅ | Application autonome. Plus accessible qu'un terminal. |
| Skills et MCP | ⚠️ | Support et intégration variables selon la version de l'application. |

### Extensions IDE Codex

| Capacité | Statut | Détail |
| --- | --- | --- |
| Édition repo et git | ✅ | Pratique pour des itérations rapides. |
| Skills et MCP | ⚠️ | Variable selon l'intégration locale. |

### ChatGPT et OpenAI API

| Capacité | Statut | Détail |
| --- | --- | --- |
| OpenAI API et MCP | ✅ | Permet une orchestration sur mesure très puissante, à condition de bien maîtriser la gouvernance. |
| Codex Cloud | ⚠️ | Environnement bac à sable distant. Un cadrage explicite est requis pour maintenir la discipline de la méthode. À noter que l'interface web est particulièrement lente et instable. |
| ChatGPT et connecteurs MCP | ⚠️ | Le protocole MCP local n'est pas géré nativement dans ChatGPT web. Il existe des dépendances réseau et administrateur. |

