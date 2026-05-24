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
3. **Charge le strict nécessaire.** Lis le `framework` et le `prompt` indiqués pour l'étape courante — rien de plus.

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
2. CHARGE    → le framework + le prompt de l'étape (cf. methodologie.yaml)
3. DIALOGUE  → 1 à 3 questions précises (cf. règles de facilitation, AGENTS.md)
4. RÉDIGE    → uniquement dans les balises XML de l'étape, dans le bon livrable
5. VALIDE    → invite l'utilisateur à cocher la checklist HITL
6. TRANSITE  → si tout est coché : statut="Validé", actions_suivantes mises à jour, propose l'étape suivante
```

À chaque tour, **traite d'abord** tout commentaire présent dans le bloc
`Commentaires` du document, puis vide-le (cf. AGENTS.md, règle HITL).

---

## Ressources (chargées à la demande)

- `methodologie.yaml` — la séquence (racine du repo). **Source de vérité.**
- `references/strategic-frameworks.md` — PESTEL, Porter, VRIO, SWOT, BCG, Ansoff, Océan Bleu, JTBD, VPC, etc.
- `references/gtm-methodology.md` — la séquence GTM détaillée (étapes 7→10).
- `references/adf.md` — le format de document ADF.
- `prompts/management/` — analyse_action, etude_de_marche, brainstorm.
- `prompts/marketing/agents_marketing.md` — les 6 rôles d'agent.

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
