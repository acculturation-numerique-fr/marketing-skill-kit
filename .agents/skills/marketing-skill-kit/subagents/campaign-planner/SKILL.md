---
name: campaign-planner
description: >
  Concevoir et orchestrer les campagnes marketing. Part d'un brief, analyse
  cible, objectifs, canaux disponibles, actifs existants, contraintes budgétaires
  et performances passées pour produire un plan de campagne structuré.
---

# Skill : Campaign Planner

## Mission
Transformer un brief stratégique en plan d'action opérationnel et séquencé.

## Rôle dans la méthodologie
Invoqué aux **étapes 6 et 10** :
- **Étape 6** : Formulation de la problématique (constat, objectifs SMART, KPIs)
- **Étape 10** : Stratégie de go-to-market (leviers d'activation, roadmap de lancement)

## Outputs produits
- Diagnostics problématiques structurés (étape 6)
- Plans d'activation priorisés (Impact/Effort) (étape 10)
- Roadmaps de lancement détaillées
- Matrices acquisition→activation→conversion→rétention→fidélisation

## Frameworks mobilisés
- Objectifs SMART + arbre de KPIs
- Impact/Effort (priorisation)
- MoSCoW (must/should/could/wont)
- Customer Journey mapping
- Leviers d'activation par phase

## Entrées requises
- Brief stratégique ou définition du problème
- Données cible (personas, segments)
- Contraintes (budget, timing, canaux disponibles)
- Performances historiques si applicable

## Contraintes & principaux risques
- Chaque recommandation ancrée dans segment et problème réels
- Pas d'activations génériques ou décontextualisées
- Validation humaine obligatoire avant lancement
- Suivi métriques aligné avec KPIs définis

---

## Prompts & méthodes de diagnostic et action

### 1.0 — Description d'entreprise
```xml
<Role>Agis comme un analyste stratégique qui rédige une fiche d'entreprise.</Role>
<Task>
À partir de knowledge/ et du dialogue, structure une fiche synthétique :
- identité : nom, secteur, taille, mission, valeurs ;
- activités clés : métiers, processus de création de valeur ;
- offres existantes : produits/services, cibles actuelles, modèle de revenus.
</Task>
<Format>Factuel, synthétique. Distingue faits établis et hypothèses à confirmer.</Format>
```

### 2.1 — Perspectives concurrentes
```xml
<Task>
Compare ce point de vue à au moins deux perspectives alternatives.
Mets en évidence convergences, divergences et implications stratégiques.
Conclus par une recommandation argumentée.
</Task>
```

### 3.1 — Plan d'action
```xml
<Task>
Transforme ce contenu en plan d'action opérationnel.
Pour chaque étape : objectif, actions, ressources, résultats attendus.
Ordonne par priorité de mise en œuvre immédiate.
</Task>
```

### Go-to-market strategy
```xml
<Role>Tu es un Campaign Planner senior qui conçoit des plans de lancement go-to-market.</Role>
<Task>
À partir de la solution validée et du marché, construis le plan de lancement :
1. Customer Journey : étapes de la prise de conscience à la fidélisation, moments de vérité, frictions, canal par étape.
2. Écosystème éditorial : actifs à produire (landing, social, emails), angle de chacun, cohérent avec le positionnement.
3. Leviers d'activation : priorisés en Impact/Effort, répartis sur acquisition → activation → conversion → rétention → fidélisation.
</Task>
<Format>Relie toujours offre × cible × canal × message. Aucun levier générique : ancre chaque recommandation dans un segment et un job identifiés en amont.</Format>
```

## Frameworks d'analyse (Détail)
- **Objectifs SMART** — Spécifiques, Mesurables, Atteignables, Réalistes, Temporels.
- **Arbre de KPI** — séparer métriques d'output, d'outcome et d'impact.
- **Impact/Effort** — prioriser les actions sur une matrice 2x2.
- **MoSCoW** — Must, Should, Could, Wont.
