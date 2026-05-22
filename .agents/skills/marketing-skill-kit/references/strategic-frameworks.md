# Référence : Frameworks stratégiques

> Boîte à outils d'analyse. L'orchestrateur charge **uniquement** le framework
> indiqué pour l'étape courante dans `methodologie.yaml`. Chaque entrée :
> à quoi ça sert + quand l'utiliser.

---

## Analyse externe (marché, étape 2)

- **PESTEL** — six dimensions du macro-environnement (Politique, Économique, Socioculturel, Technologique, Environnemental, Légal). Sert à repérer tendances lourdes et ruptures. *À l'étape 2, balise `<environnement>`.*
- **5 forces de Porter** — intensité concurrentielle : pouvoir des fournisseurs, des clients, menace des entrants, des substituts, rivalité interne. *Étape 2, balise `<concurrence>`.*
- **Market sizing (TAM / SAM / SOM)** — potentiel de marché, top-down ET bottom-up, hypothèses explicitées. *À mobiliser si l'utilisateur veut chiffrer l'opportunité.*

## Hiérarchisation des cibles (étape 3)

- **Personas** — profils fondés sur des comportements, pas des données démographiques génériques. Pour chacun : déclencheur d'achat, processus de décision, objection n°1, canal d'acquisition. *Étape 3, balise `<segments_clients>`.*
- **Matrice de priorisation** — croiser attractivité du segment × capacité à servir, pour trancher les cibles prioritaires.

## Analyse interne (entreprise, étapes 1 & 4)

- **Chaîne de valeur (Porter)** — décompose activités principales (logistique, production, marketing, services) et de soutien (infrastructure, RH, R&D, achats) ; révèle où la valeur se crée et où elle se perd. *Étape 1.*
- **VRIO** — une ressource est-elle un avantage durable ? Quatre tests : Valeur, Rareté, Imitabilité, Organisation. *Étape 4, balise `<forces_faiblesses>`.*

## Synthèse interne × externe (étape 5)

- **SWOT** — Forces/Faiblesses (interne) × Opportunités/Menaces (externe). **À n'utiliser qu'en synthèse**, après les analyses interne et externe — jamais comme premier outil. *Étape 5, balise `<diagnostic_offre>`.* Prolonger en matrice d'action 2×2 : Forces×Opportunités = attaque ; Faiblesses×Menaces = survie.

## Portefeuille & croissance (optionnel, si plusieurs offres)

- **Matrice BCG** — vaches à lait, vedettes, dilemmes, poids morts (part de marché relative × croissance).
- **Matrice McKinsey / ADL** — versions multicritères / cycle de vie de la BCG.
- **Matrice d'Ansoff** — pénétration, développement produit, développement marché, diversification.
- **Océan Bleu** — sortir de la concurrence frontale par l'innovation-valeur (différenciation + maîtrise des coûts). *Mobilisé étape 8 pour le positionnement.*

## Cadrage du problème (étape 6)

- **Objectifs SMART** — Spécifiques, Mesurables, Atteignables, Réalistes, Temporels.
- **Arbre de KPI** — séparer métriques d'output, d'outcome et d'impact.
- **Analyse de cause racine** — distinguer symptômes et causes.

## Design de la solution (étapes 7 → 10)

- **JTBD (Jobs To Be Done)** — quel « job » le client cherche-t-il à accomplir ? *Étape 7, balise `<jtbd>`.*
- **USP (Unique Selling Proposition)** — la promesse différenciante en une phrase. *Étape 8.*
- **Value Proposition Canvas** — pains / gains du client face aux pain relievers / gain creators de l'offre. *Étape 9, balise `<value_proposition_canvas>`.*
- **Customer Journey** — étapes du parcours, moments de vérité, points de friction. *Étape 10, balise `<customer_journey>`.*
- **Impact/Effort & MoSCoW** — prioriser les actions et les leviers d'activation. *Étape 10.*

---

## Techniques d'animation (mobilisables à tout moment)

- **Génération d'idées** : brainstorming, brainwriting (6-3-5), rolestorming, SCAMPER, 6 chapeaux de Bono.
- **Exploration** : World Café, Design Thinking, Fishbowl.
- **Convergence** : dot voting, Impact/Effort, MoSCoW, analyse multicritères pondérée.
- **Gestion des risques** : pré-mortem, AMDEC, Monte-Carlo.

> Le détail opérationnel du rolestorming est dans `prompts/management/brainstorm.md`.
