# AUDIT — Kit agentique d'analyse et de décision marketing

Date: 2026-05-25  
Périmètre: `/home/tco/Bureau/projets/agents/marketing-skill-kit`

---

## 1) Rappel du scope

Le projet est un **kit agentique marketing** qui vise à produire, avec validation humaine, 5 livrables ADF (`ENTREPRISE`, `MARCHE`, `PROBLEME`, `SOLUTION`, `GTM`) au travers d'une méthode en 10 étapes.

### Objectif produit prioritaire
- **Démarrage étudiant en moins de 5 minutes**.
- Priorité d'usage: **navigateur web (cloud)**.
- Plan B: si la version web native est trop limitée, passer par **MCP** (serveur unique ou double serveur).

### Exigences non négociables
1. Écriture ciblée sur balises ADF (pas de réécriture globale).
2. Validation Human-in-the-Loop (HITL) maintenue.
3. Séparation claire entre contenu étudiant (`workspace`) et templates (`templates`).
4. Traçabilité des modifications (logs / audit).

---

## 2) Partie Claude (Anthropic)

## 2.1 Ce qui marche très bien
### Claude Code (local / terminal)
- Fit fort avec l'architecture actuelle (repo + scripts + état fichier persistant).
- Compatible avec la logique ADF et la progression d'étapes.
- MCP supporté en local (`stdio`) et distant (`SSE/HTTP`).

### Claude Web + GitHub connector
- Très bon pour lecture/revue/coaching.
- Démarrage rapide sans terminal.

## 2.2 Limites en web cloud (sans MCP)
1. Les conventions `/init`, `/next`, `/mode` ne sont pas des commandes système garanties.
2. Les garde-fous de `install.sh`/`.claude/settings.local.json` ne sont pas un enforcement web natif.
3. Le modèle "repo stateful" (écriture persistante dans `workspace/*.md`) est partiel sans couche outillée dédiée.
4. `runSubagent(...)` est un pattern d'orchestration conceptuel, pas une primitive plateforme standardisée en web.

## 2.3 Implication
- **Go partiel** en web pur (lecture + coaching + patch manuel).
- **Go complet** en web si ajout d'un **custom connector MCP**.

---

## 3) Partie Codex (OpenAI)

## 3.1 Ce qui est aligné
### Codex local/CLI/IDE
- Très bon fit avec la structure repo-first et l'édition ciblée.
- MCP supporté (CLI/IDE), configuration partageable.
- Exécution terminal et workflows Git naturels.

### Codex cloud environment
- Compatible pour opérations repo + terminal sandbox.
- Très utile pour tests, onboarding technique, QA documentaires.

## 3.2 Limites à surveiller
1. Qualité dépend du montage réel du repo dans l'environnement.
2. Les comportements Git doivent être cadrés (éviter amend/rewrite non demandés).
3. Les scripts d'init doivent rester canon (`./install.sh project` puis `./install.sh reset`).

## 3.3 Implication
- **Go complet** pour local-first.
- Pour étudiants non techniques, Codex seul ne résout pas l'exigence "zéro terminal".

---

## 4) Schémas Mermaid

## 4.1 Décision produit (simple)

```mermaid
flowchart TD
    A[Objectif: init etudiant < 5 min] --> B{Canal principal = navigateur web ?}
    B -->|Oui| C[Claude Web + GitHub connector]
    C --> D{Besoin d'ecriture fiable\netat persistant ?}
    D -->|Non| E[Mode coaching + patch manuel]
    D -->|Oui| F[Ajouter MCP]
    F --> G{Exigence securite/gouvernance elevee ?}
    G -->|Non| H[MCP unique]
    G -->|Oui| I[Double MCP]
    B -->|Non| J[Codex / Claude Code local-first]
```

## 4.2 Architecture cible MCP (lisible)

```mermaid
flowchart LR
    U[Etudiant<br/>Navigateur] --> CW[Claude Web]

    CW -->|Connector 1| MA[MCP Authoring]
    CW -->|Connector 2 optionnel| MR[MCP Research]

    MA --> WS[workspace/*.md]
    MA --> KN[knowledge/]
    MA --> TP[templates/ (lecture seule)]
    MA --> MY[methode.yaml]

    MR --> EXT[Sources externes<br/>Web, APIs, bases]
```

## 4.3 Répartition des responsabilités

```mermaid
flowchart TB
    O[Orchestrateur logique] --> S1[Plan d'etape]
    O --> S2[Questions de cadrage]
    O --> S3[Validation HITL]

    M[MCP Authoring] --> A1[Read document]
    M --> A2[Update XML blocks]
    M --> A3[Set validation state]
    M --> A4[Advance step]

    R[MCP Research] --> R1[Market signals]
    R --> R2[Benchmarks]
    R --> R3[External evidence]
```

---

## 5) Recommandations exécutives

## 5.1 Recommandation principale (ordre de marche)
1. **Phase 1 immédiate (web rapide)**: Claude Web + GitHub connector, avec process manuel documenté.
2. **Phase 2 robuste (web stateful)**: construire un **MCP serveur unique** avec 6 tools minimum:
   - `get_status`
   - `init_from_templates`
   - `read_document`
   - `update_step_blocks`
   - `set_step_validation`
   - `advance_step`
3. **Phase 3 (si nécessaire)**: passer à **double MCP** (`Authoring` + `Research`) pour isolation sécurité et gouvernance avancée.

## 5.2 Standards d'implémentation à respecter
1. API orientée tools, stateless et idempotente.
2. Validation serveur stricte (frontmatter + balises autorisées + étape active).
3. Scopes filesystem minimaux et audit logs systématiques.
4. Séparation `propose_update` / `apply_update` pour préserver HITL.
5. Défenses explicites contre prompt injection / exfiltration inter-tools.

## 5.3 Go / No-Go
- **Codex / Claude Code local-first**: **Go**.
- **Claude Web connector-only**: **Go partiel** (coaching + patch manuel).
- **Web "comme local"**: **Go** uniquement avec **MCP**.

---

## Sources officielles (sélection)

### Anthropic
- Claude Code setup: https://docs.anthropic.com/en/docs/claude-code/getting-started
- Claude Code MCP: https://docs.anthropic.com/en/docs/claude-code/mcp
- MCP overview: https://docs.anthropic.com/en/docs/mcp
- Custom connectors (remote MCP): https://support.anthropic.com/en/articles/11175166-getting-started-with-custom-integrations-using-remote-mcp
- Building custom connectors: https://support.anthropic.com/en/articles/11503834-building-custom-connectors-via-remote-mcp

### OpenAI
- Connectors + MCP (API): https://platform.openai.com/docs/guides/tools-connectors-mcp
- MCP overview: https://platform.openai.com/docs/mcp/overview
- Docs MCP: https://platform.openai.com/docs/docs-mcp
- Developer mode & MCP apps (ChatGPT): https://help.openai.com/en/articles/12584461-developer-mode-and-full-mcp-connectors-in-chatgpt-beta
- Codex use cases: https://developers.openai.com/codex/explore
