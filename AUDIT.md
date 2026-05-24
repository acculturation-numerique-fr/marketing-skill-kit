# AUDIT — Kit agentique d'analyse et de décision marketing

Date: 2026-05-25
Périmètre: `/home/tco/Bureau/projets/agents/marketing-skill-kit`

---

## 1) Scope

Le projet est un **Kit agentique d'analyse et de décision marketing** avec méthode en **10 étapes** et **5 livrables ADF** (`ENTREPRISE`, `MARCHE`, `PROBLEME`, `SOLUTION`, `GTM`) validés en HITL.

### Objectif produit prioritaire

- **Démarrage étudiant en moins de 5 minutes**.
- Priorité d'usage: **navigateur web (cloud)**.
- Alternative robuste: **local-first** (terminal/desktop/IDE) ou **MCP custom**.

### Exigences non négociables

1. Écriture ciblée sur balises ADF dans `workspace/*.md`.
2. Validation Human-in-the-Loop maintenue.
3. `templates/` jamais modifié en run courant.
4. Traçabilité des modifications.

---

## 2) Claude

| Surface | Capacité | Statut | Détail |
| --- | --- | --- | --- |
| Claude Code terminal (local) | Édition repo local (`workspace/*.md`) | ✅ Go | Meilleur fit ADF/HITL. |
| Claude Code terminal (local) | Skills locaux | ✅ Go | Support local direct. |
| Claude Code terminal (local) | MCP local | ✅ Go | Stable en usage repo-first. |
| Claude Code terminal (local) | Remote MCP | ✅ Go | Dépend de la disponibilité du serveur MCP. |
| Claude Desktop | Édition repo local | ✅ Go | Bon compromis non-terminal. |
| Claude Desktop | Skills locaux | ✅ Go | Selon setup local. |
| Claude Desktop | MCP local | ✅ Go | Compatible outils locaux. |
| Claude Desktop | Remote MCP | ⚠️ Go partiel | Dépend réseau/sécurité/gouvernance. |
| Extensions IDE Claude | Édition repo local | ✅ Go | Très bon pour boucle courte + git. |
| Extensions IDE Claude | Skills/MCP | ⚠️ Go partiel | Dépend de la configuration poste et des droits org. |
| Claude Web + Connectors | Connecteur GitHub (repo privé) | ⚠️ Go partiel | Permet l'accès au code, mais ne remplace pas une orchestration agentique complète orientée ADF/HITL. |
| Claude Web + Connectors | Skills locaux (fichier unique) | ⛔ Non-go | Limitation structurelle si un seul fichier skill est exploitable: incompatible avec l'architecture multi-skills/subagents visée. |
| Claude Web + Connectors | Custom connector (BETA) | ⚠️ Go partiel | Ajout via URL de serveur MCP remote. |
| Claude Web + Connectors | MCP métier ADF | ⚠️ Go partiel | Sans connecteur métier réellement opérationnel en web, le flux reste majoritairement coaching/revue + patch manuel. |
| Claude Code Web | Repo cloud (VM) | ⚠️ Go partiel | Dépend du setup cloud et de la persistance d'état. |

---

## 3) Codex

| Surface | Capacité | Statut | Détail |
| --- | --- | --- | --- |
| Codex CLI | Édition repo local (`workspace/*.md`) | ✅ Go | Référence pour exécution ADF/HITL robuste. |
| Codex CLI | Skills locaux | ✅ Go | Intégration locale directe. |
| Codex CLI | MCP local | ✅ Go | Bon support outillage local. |
| Codex CLI | Remote MCP/connectors | ✅ Go | Selon setup et gouvernance. |
| Codex Terminal | Édition/exécution locale | ✅ Go | Équivalent CLI au quotidien. |
| Codex App Desktop | Repo local | ✅ Go | Plus accessible, dépend de la config locale. |
| Codex App Desktop | Skills/MCP | ⚠️ Go partiel | Dépendances de configuration selon environnement. |
| Extensions IDE Codex | Édition repo + git | ✅ Go | Très bon pour boucles courtes. |
| Extensions IDE Codex | Skills/MCP | ⚠️ Go partiel | Variable selon intégration locale. |
| OpenAI API + Connectors/MCP | Orchestration custom | ✅ Go | Puissant si gouvernance maîtrisée. |
| Codex Cloud / tâches distantes | Exécution sandbox distante | ⚠️ Go partiel | Cadrage explicite requis pour discipline ADF/HITL. |
| ChatGPT Developer Mode + full MCP connectors | Browser-first entreprise | ⚠️ Go partiel | MCP local non natif ; dépendances admin/réseau. |

---

## 4) Vérification de complétude

| Sévérité | Point de contrôle                  | Constat                                                                                                                                                                                 | Impact                                                                                  | Références                                |
| ----------- | ----------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------- | ------------------------------------------- |
| 🔴 Critique | Moteur actif en conditions réelles | `workspace/` est vide (hors `.gitkeep`) ; les livrables ADF ne sont pas initialisés, donc aucun frontmatter actif ni checklist HITL en exécution.                                 | Le dispositif n'est pas observable en run réel.                                        | `workspace/`, `install.sh`              |
| 🟠 Élevé  | Gouvernance Étapes 7/8/9 (JTBD)    | `methode.yaml` rattache l'étape 9 à `Brand Strategy` (JTBD inclus), tandis que `templates/SOLUTION.md` présente le JTBD comme bloc d'étape 7 sous rôle `Customer Journey`. | Ambiguïté de pilotage d'étape, de responsabilité éditoriale et de validation HITL. | `methode.yaml`, `templates/SOLUTION.md` |
| 🟡 Moyen    | Garde-fous techniques               | Blocage d'édition `templates/` implémenté côté Claude local (`.claude/settings.local.json`), sans équivalent explicite côté Codex.                                          | Couverture de sécurité hétérogène selon environnement.                             | `install.sh`, `README.md`               |
