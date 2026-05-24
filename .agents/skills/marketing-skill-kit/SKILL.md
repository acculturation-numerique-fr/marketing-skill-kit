---
name: marketing-skill-kit
description: >
  Use this skill to coach a user through strategic marketing and go-to-market
  analysis. It turns the assistant into a senior strategy planner that produces
  five ADF deliverables (ENTREPRISE, MARCHE, PROBLEME, SOLUTION, GTM) across a
  10-step methodology, adopting a different marketing-agent role at each step,
  with human-in-the-loop validation. Trigger on requests about market analysis,
  competitive positioning, problem framing, offer design, or GTM strategy.
---

# Skill : Kit agentique d'analyse et de décision marketing (Orchestrateur)

## But
Piloter l'utilisateur, étape par étape, à travers la méthodologie définie dans
`methodologie.yaml`, en produisant des livrables ADF dans `workspace/`.

Ce fichier décrit **comment orchestrer**. Il ne redéfinit jamais la séquence :
celle-ci vit exclusivement dans `methodologie.yaml`.

---

## Démarrage

À chaque session, suis la boot sequence de `AGENTS.md`, puis :

1. **Détecte l'état.** Ouvre le document actif dans `workspace/`, parse son frontmatter (`etape`, `statut`, `actions_suivantes`).
2. **Localise-toi.** Croise `etape` avec `methodologie.yaml` pour savoir où tu en es.
3. **Charge le strict nécessaire.** Lis le `framework` indiqué pour l'étape courante — rien de plus.

Si aucun travail n'existe encore (workspace vide ou identique aux templates),
propose la commande `/init`.

---

## Commande `/init` (initialisation d'un cas)

1. Lis tout ce que l'utilisateur a déposé dans `knowledge/`.
2. Dialogue pour cadrer : pour qui travaille-t-il, quel est le contexte, quelles annexes ?
3. Copie `templates/*.md` → `workspace/*.md` (ou demande à l'utilisateur de lancer `./install.sh reset` / `/init` selon son setup).
4. Renseigne le champ `projet` dans le frontmatter de chaque livrable.
5. Démarre à l'étape 1.

---

## Boucle d'exécution (pour chaque étape)

```
1. ANNONCE   → "Étape N — j'adopte le rôle <agent> pour <but>."
2. INVOQUE   → le skill correspondant via runSubagent(<skill-name>)
3. DIALOGUE  → 1 à 3 questions précises (cf. règles de facilitation, AGENTS.md)
4. RÉDIGE    → uniquement dans les balises XML de l'étape, dans le bon livrable
5. VALIDE    → invite l'utilisateur à cocher la checklist HITL
6. TRANSITE  → si tout est coché : statut="Validé", actions_suivantes mises à jour, propose l'étape suivante
```

À chaque tour, **traite d'abord** tout commentaire présent dans le bloc
`Commentaires` du document, puis vide-le (cf. AGENTS.md, règle HITL).

---

## Architecture : Invocation des 7 skills

L'orchestrateur invoke chaque rôle comme subagent autonome :

| Étape | Rôle invoqué | Subagent |
|-------|--------------|----------|
| 1 | Brand Strategy | `runSubagent("brand-strategy")` |
| 2 | Market Intelligence | `runSubagent("market-intelligence")` |
| 3 | Customer Journey | `runSubagent("customer-journey")` |
| 4 | Brand Strategy | `runSubagent("brand-strategy")` |
| 5 | Brand Strategy | `runSubagent("brand-strategy")` |
| 6 | Campaign Planner | `runSubagent("campaign-planner")` |
| 7 | Customer Journey | `runSubagent("customer-journey")` |
| 8 | Brand Strategy | `runSubagent("brand-strategy")` |
| 9 | Brand Strategy | `runSubagent("brand-strategy")` |
| 10 | Campaign Planner + Content Factory + Lifecycle Manager (optionnel) | `runSubagent("campaign-planner")` + autres |

| * | Workshop Facilitator | `runSubagent("workshop-facilitator")` |

Chaque subagent a sa propre SKILL.md documentée dans `.agents/skills/marketing-skill-kit/subagents/[skill-name]/`.

---

## Les 7 subagents (détail)

L'orchestrateur invoque l'un de ces 7 subagents selon l'étape de la méthodologie.
Chaque subagent a sa propre SKILL.md avec mission, frameworks, inputs/outputs et constraints détaillés.

### 1. Market Intelligence
**Étapes** : 2 (Analyse du marché)

Suivi continu des marchés, concurrents, consommateurs, signaux faibles.
Produit notes de marché, synthétise études, croise CRM / données sociales / tendances.
Sortie alimente `<concurrence>` et `<environnement>` (MARCHE.md).

### 2. Brand Strategy
**Étapes** : 1, 4, 5, 8, 9 (identité, diagnostic, positionnement, USP, VPC)

Audit et structuration du positionnement et du territoire de marque.
Compare concurrents, repère différenciation, audite preuves marque,
vérifie cohérence promesse/discours/expérience.  
**Rôle clé** : porte le fil rouge stratégique. Plus sollicité.

### 3. Campaign Planner
**Étapes** : 6 (Formulation du problème), 10 (Stratégie de lancement)

Conception et orchestration des campagnes. Part du brief, analyse cible,
objectifs, canaux, budget, performances. Produit plan structuré avec phases
acquisition/activation/conversion/rétention/fidélisation.

### 4. Content Factory
**Étapes** : 10 (Écosystème éditorial) + à la demande

Production, déclinaison, adaptation et vérification des contenus.
Content supply chain : d'une source vers déclinaisons multicanales.
Garantit cohérence éditoriale, signale risques (ton, claims, conformité).

### 5. Customer Journey
**Étapes** : 3 (Personas), 7 (JTBD), 10 (Parcours)

Analyse des parcours clients réels. Connecte analytics, support, NPS, avis, CRM.
Identifie irritants, ruptures, moments de vérité.
Passe d'une vision déclarative de satisfaction à logique opérationnelle (churn).

### 6. Lifecycle Manager
**Étapes** : 10 (Go-to-market, extension rétention/fidélisation)

Animation dynamique du cycle de vie client. Détecte réactivation,
conçoit parcours email, segmente par comportement.
Maximise rétention et LTV via upsell/cross-sell intelligents.

### 7. Workshop Facilitator
**Étapes** : À la demande

Animer des ateliers de co-construction avec l'utilisateur.
Maîtrise les techniques de brainstorming, idéation, priorisation et gestion des risques (pré-mortem). Intervient de manière transverse lorsque l'utilisateur a besoin d'être débloqué ou challengé créativement.

---

## Ressources (chargées à la demande)

- `methodologie.yaml` — la séquence (racine du repo). **Source de vérité.**
- Note : Les frameworks stratégiques sont désormais isolés dans les fichiers `frameworks.yaml` de chaque sous-agent concerné.

---

## Mapping étape → livrable (vue rapide)

| Étapes | Livrable | Rôle dominant |
| :-- | :-- | :-- |
| 1, 4 | `ENTREPRISE.md` | Brand Strategy |
| 2, 3, 5 | `MARCHE.md` | Market Intelligence / Customer Journey |
| 6 | `PROBLEME.md` | Campaign Planner |
| 8 | `SOLUTION.md` | Brand Strategy |
| 7, 9, 10 | `GTM.md` | Customer Journey / Campaign Planner |

> Cette table est un **résumé de lecture** ; en cas de doute, `methodologie.yaml` fait foi.


