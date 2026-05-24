# Audit stratégique et technique — Déploiement du **Kit agentique d'analyse et de décision marketing**

Date: 2026-05-25  
Périmètre: `/home/tco/Bureau/projets/agents/marketing-skill-kit`  
Auteur: synthèse opérationnelle (retours terrain + documentation officielle Anthropic/OpenAI)

---

## 1) Rappel du scope produit

Le projet vise à transformer un modèle conversationnel en **planneur stratégique senior** au travers:
- d'une méthodologie structurée en **10 étapes**;
- de **5 livrables ADF** (`ENTREPRISE`, `MARCHE`, `PROBLEME`, `SOLUTION`, `GTM`);
- d'un orchestrateur + sous-agents spécialisés;
- d'une validation **Human-in-the-Loop** (HITL).

Objectif opérationnel prioritaire:
- **initialiser l'expérience pour des étudiants en moins de 5 minutes**, idéalement via **navigateur web (cloud)**, sans dépendance forte à un terminal.

---

## 2) Ce que Claude et Codex ont appris (retour d'expérience réel)

### 2.1 Constats issus des essais Claude (web + connectors)

Points justes signalés:
1. Le design actuel du repo est d'abord optimisé pour des environnements **filesystem-first** (CLI/local).
2. En web pur, les primitives implicites de type `runSubagent(...)` sont conceptuelles; elles ne sont pas des appels garantis par la plateforme.
3. Le modèle "document as state" (écriture dans `workspace/*.md`, progression de statut, checklists HITL comme gate) dépend d'une capacité d'écriture persistante qui n'est pas native dans toutes les surfaces web.
4. `install.sh` et `.claude/settings.local.json` sont pertinents en local (Claude Code), pas comme mécanisme d'enforcement universel en web.
5. `/init`, `/next`, `/mode` sont des conventions prompt (utiles), mais non des commandes système natives garanties.

Conclusion Claude: l'architecture est excellente, mais sa **fidélité d'exécution** dépend de la surface produit ciblée.

### 2.2 Constats issus des essais Codex

1. Dans un environnement Codex correctement monté sur repo, le parcours fonctionne bien:
   - lecture `AGENTS.md`, `methode.yaml`, `SKILL.md`;
   - identification correcte de l'étape 1;
   - mise à jour ciblée de balise ADF.
2. Les écarts observés relèvent surtout du process:
   - risque de conserver des warnings template dans `workspace` si init faite autrement que `./install.sh reset`;
   - risque de comportements Git non souhaités (ex: `--amend`) si non contraints.
3. Le cœur méthodologique est solide; les fragilités sont dans l'adaptation au canal web.

---

## 3) Cartographie des modes d'accueil possibles (Anthropic / OpenAI)

## 3.1 Anthropic (Claude)

### A. Local / CLI / IDE (Claude Code)
- Positionnement: environnement local orienté repo + terminal.
- OS: macOS, Linux, Windows (via WSL) selon documentation.
- IDE: intégrations documentées (flux terminal intégré).
- MCP: support local `stdio` + remote `SSE/HTTP`.
- Fit avec ce repo: **très fort**.

### B. Web / Cloud (claude.ai)
- Connectors prébuilt: bonne capacité de lecture/recherche/synthèse.
- Custom connectors (remote MCP): disponibles en beta selon plan et gouvernance.
- Contrainte majeure: le serveur MCP distant doit être **publicement accessible** (ou accessible via règles réseau compatibles avec l'infra Anthropic).
- Fit avec ce repo en l'état: **partiel** sans couche MCP dédiée.

### C. Desktop / Mobile Claude
- Claude Desktop: peut consommer MCP.
- Distinction importante:
  - connecteurs remote MCP brokerés cloud;
  - mécanismes locaux spécifiques Desktop séparés.

## 3.2 OpenAI (Codex + ChatGPT + API)

### A. Codex
- Codex cloud environments: repo GitHub + terminal sandbox.
- Codex CLI/IDE: support MCP, configuration partageable.
- Modèles Codex orientés coding agentique disponibles via API.
- Fit avec ce repo: **fort** en mode local-first / cloud-terminal.

### B. ChatGPT (web)
- Connectors intégrés (lecture + actions selon outil et permissions).
- Developer mode + apps/connecteurs MCP (beta selon plans), avec write/modify en déploiement progressif.
- Fit avec ce repo: **partiel à fort** selon existence d'un MCP serveur bien conçu.

### C. OpenAI API
- Support connecteurs + serveurs MCP distants.
- Existence d'un MCP public de docs OpenAI (`https://developers.openai.com/mcp`) utile comme référence technique.

---

## 4) Ce que cela implique concrètement pour ce projet

### Schéma de décision (web cloud vs local)

```mermaid
flowchart TD
    A[Objectif principal] --> B{Init etudiant < 5 min\nvia navigateur ?}
    B -->|Oui| C[Claude Web + GitHub connector\nPhase 1 rapide]
    C --> D{Besoin de writeback\netat fiable ?}
    D -->|Oui| E[MCP serveur\nPhase 2 robuste]
    D -->|Non| F[Process manuel\ncoaching documentaire]
    B -->|Non| G[Codex / Claude Code local-first]
    E --> H{Exigence securite forte ?}
    H -->|Oui| I[Double MCP\nAuthoring + Research]
    H -->|Non| J[MCP unique]
```

## 4.1 Si la priorité est "moins de 5 minutes" pour étudiants (web browser)

### Option rapide (sans backend nouveau)
- Canal: Claude web + connector GitHub.
- Valeur: onboarding ultra rapide, aucune installation terminal.
- Limite: état documentaire plus manuel (copier/coller de deltas), enforcement faible.
- Verdict: **Go partiel**.

### Option robuste (web proche du local)
- Canal: custom connector MCP.
- Valeur: writeback contrôlé, progression d'étape fiable, HITL instrumenté.
- Coût: dev backend + sécurité + hébergement + monitoring.
- Verdict: **Go complet** (si build correctement).

## 4.2 Si la priorité est fiabilité immédiate
- Canal: Claude Code/Codex local-first.
- Verdict: **Go immédiat**.

---

## 5) Trois architectures cibles possibles

## Option 1 — Allègement drastique (web-only, sans MCP)

Principe:
- Transformer le kit en mode "coach documentaire" unique (moins d'agentivité filesystem).

Actions:
1. Fusionner les consignes d'orchestration en un prompt web-safe.
2. Réduire les dépendances à l'écriture persistante.
3. Conserver ADF comme format de réponse, mais appliquer manuellement dans le repo.

Avantages:
- time-to-value très rapide;
- zéro infra backend.

Limites:
- pas de garanties fortes d'intégrité d'état;
- plus de charge manuelle côté formateur/étudiant.

Quand choisir:
- pilote court, budget technique nul, focus pédagogie.

## Option 2 — MCP serveur unique (recommandation par défaut)

Principe:
- Un seul serveur MCP expose tous les tools du kit.

Tools minimum:
1. `get_status`
2. `init_from_templates`
3. `read_document`
4. `update_step_blocks`
5. `set_step_validation`
6. `advance_step`

Avantages:
- architecture simple à opérer;
- source de vérité unique;
- expérience web proche du local.

Limites:
- nécessite rigueur forte sur auth/scopes/validation.

Quand choisir:
- cible web sérieuse, volumétrie standard, équipe technique compacte.

## Option 3 — Double MCP serveur (à documenter et envisageable)

Principe:
- Séparer les responsabilités en deux serveurs MCP:
  - **MCP-Authoring**: lecture/écriture ADF, progression d'étapes, validation HITL.
  - **MCP-Research**: collecte externe, benchmarks, enrichissements marché.

Avantages:
- isolation sécurité (le serveur écriture n'a pas forcément accès au web large);
- séparation des risques de prompt injection/exfiltration;
- meilleure gouvernance par domaine.

Limites:
- complexité d'orchestration plus élevée;
- coût infra et observabilité plus élevés.

Quand choisir:
- contexte entreprise/école avec exigences fortes de sécurité et audit.

---

## 6) Standards "industrie" à appliquer sans compromis (MCP)

### Architecture cible MCP (vue logique)

```mermaid
flowchart LR
    U[Etudiant - Navigateur] --> C[Claude Web]
    C -->|connector| M[MCP Authoring]
    C -->|connector optionnel| R[MCP Research]
    M --> W[workspace/*.md]
    M --> K[knowledge/]
    M --> T[templates/ lecture seule]
    M --> Y[methode.yaml]
    R --> X[Sources externes\nweb, bases, APIs]
```

1. **Tool-first, API stateless**
- endpoints orientés action métier, idempotents.

2. **Source of truth explicite**
- `workspace/*.md` = état;
- `methode.yaml` = règles;
- pas de rewrite complet hors besoin justifié.

3. **Validation serveur stricte**
- frontmatter YAML valide;
- balises XML autorisées pour l'étape;
- refus hors-scope.

4. **Sécurité by default**
- scopes filesystem minimaux;
- auth OAuth/token robuste;
- audit log complet;
- pas de shell arbitraire exposé.

5. **Contrat versionné**
- tools `v1` stables;
- JSON schema strict;
- politique de compat rétro.

6. **Observabilité opérationnelle**
- logs structurés + IDs d'événements;
- métriques: erreurs, latence, rollback, time-to-complete step.

7. **HITL natif**
- séparer `propose_update` et `apply_update`;
- jamais auto-valider les checkboxes.

8. **Sécurité LLM spécifique MCP**
- défense prompt injection inter-tools;
- limitation data exposure selon tool;
- validation anti-exfiltration sur actions d'écriture/sortie.

---

## 7) Matrice de décision (cible étudiants / formateurs / IT)

| Cible | Objectif principal | Mode recommandé | Verdict |
|---|---|---|---|
| Étudiants (browser-first) | Démarrer en <5 min sans terminal | Web + GitHub connector (phase 1), puis MCP (phase 2) | Go partiel puis Go complet |
| Formateurs | Répéter ateliers avec contrôle | MCP serveur unique minimum | Go |
| Équipe IT / Ops | Sécurité + audit + gouvernance | Double MCP (Authoring + Research) | Go si capacité infra |

---

## 8) Plan de rollout recommandé (pragmatique)

## Phase 0 — Stabilisation actuelle (déjà en grande partie atteinte)
- Repo propre, docs clarifiées, nomenclature cohérente, parcours 10 étapes stable.

## Phase 1 — Web immédiat (2 à 7 jours)
1. Déployer usage Claude web + connector GitHub.
2. Publier guide "mode manuel" (copier/coller de deltas ADF).
3. Limiter promesse produit à lecture/coaching + assistance rédactionnelle.

## Phase 2 — MCP MVP (2 à 4 semaines)
1. Implémenter 6 tools cœur.
2. Sécuriser auth + scopes + logs.
3. Tester en cohorte pilote étudiants.
4. Mesurer: temps d'init (<5 min), taux d'étapes complétées, incidents.

## Phase 3 — MCP renforcé (4 à 8 semaines)
- Ajout mode double MCP si nécessaire (sécurité/scale/gouvernance).

---

## 9) Ce qu'il faut promettre (et ne pas promettre)

## À promettre dès maintenant
- Méthodologie robuste et guidage stratégique.
- Démarrage rapide web en mode connecté.
- Compatibilité forte local-first (Codex/Claude Code).

## À ne pas promettre sans MCP
- Writeback automatique fiable dans `workspace` depuis web.
- Enforcement dur des gates HITL en surface web pure.
- Parité parfaite web vs local sans backend dédié.

---

## 10) Verdict exécutif

1. Le kit est **techniquement mature** pour local-first (Codex/Claude Code).
2. Pour la cible étudiants browser-first, il faut assumer un **compromis court terme** (connector GitHub + process manuel).
3. Pour obtenir l'expérience "comme en local mais sur web", la voie correcte est un **MCP server**.
4. Recommandation: **MCP unique d'abord**, puis éventuel **double MCP** si les exigences sécurité/gouvernance l'imposent.

---

## 11) Sources officielles utilisées

### Anthropic
- Claude Code setup: https://docs.anthropic.com/en/docs/claude-code/getting-started
- Claude Code MCP: https://docs.anthropic.com/en/docs/claude-code/mcp
- MCP overview: https://docs.anthropic.com/en/docs/mcp
- MCP connector (API): https://docs.anthropic.com/en/docs/agents-and-tools/mcp-connector
- Custom connectors (help): https://support.anthropic.com/en/articles/11175166-getting-started-with-custom-integrations-using-remote-mcp
- Building custom connectors: https://support.anthropic.com/en/articles/11503834-building-custom-connectors-via-remote-mcp
- Pre-built web connectors: https://support.anthropic.com/en/articles/11176164-pre-built-connectors-using-remote-mcp

### OpenAI
- Connectors + MCP (API): https://platform.openai.com/docs/guides/tools-connectors-mcp
- MCP overview/building: https://platform.openai.com/docs/mcp/overview
- Docs MCP: https://platform.openai.com/docs/docs-mcp
- Developer mode + MCP apps (Help): https://help.openai.com/en/articles/12584461-developer-mode-and-full-mcp-connectors-in-chatgpt-beta
- Codex models: https://developers.openai.com/api/docs/models/gpt-5-codex
- Codex use cases: https://developers.openai.com/codex/explore
