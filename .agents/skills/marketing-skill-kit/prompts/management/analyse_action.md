# Prompts — Analyse, décision, action

Un système en 3 niveaux : diagnostiquer → challenger → activer.
Les ancres (`1.0`, `1.3`, `3.1`…) sont référencées depuis `methodologie.yaml`.

---

## 1.0 — Description d'entreprise  {#1.0}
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

## 1.1 — Cartographie des enjeux  {#1.1}
```xml
<Role>Agis comme un conseiller stratégique senior.</Role>
<Task>
Analyse les documents de knowledge/ et structure ta réponse en trois parties :
- enseignements-clés ;
- opportunités sous-exploitées ou négligées ;
- actions prioritaires à court terme.
</Task>
<Format>Concis, hiérarchisé, orienté décision.</Format>
```

## 1.2 — Principes fondamentaux  {#1.2}
```xml
<Task>
Identifie et explicite les principes ou modèles mentaux sous-jacents à ce contenu.
Explique chacun de façon synthétique et montre leurs relations.
Organise la réponse en système cohérent.
</Task>
```

## 1.3 — Analyse critique des hypothèses  {#1.3}
```xml
<Role>Regard expert et critique.</Role>
<Task>
Identifie les hypothèses implicites, biais, angles morts, limites et éléments
sous-exploités. Mets en évidence les risques et opportunités associés.
</Task>
```

## 2.1 — Perspectives concurrentes  {#2.1}
```xml
<Task>
Compare ce point de vue à au moins deux perspectives alternatives.
Mets en évidence convergences, divergences et implications stratégiques.
Conclus par une recommandation argumentée.
</Task>
```

## 2.2 — Insights différenciants  {#2.2}
```xml
<Task>
Identifie les idées qui contredisent la pensée dominante.
Transforme-les en insights exploitables et explique en quoi ils créent un
avantage compétitif.
</Task>
```

## 3.1 — Plan d'action  {#3.1}
```xml
<Task>
Transforme ce contenu en plan d'action opérationnel.
Pour chaque étape : objectif, actions, ressources, résultats attendus.
Ordonne par priorité de mise en œuvre immédiate.
</Task>
```

## 3.2 — Adaptation métier  {#3.2}
```xml
<Task>
Reformule ce contenu pour le rôle suivant : [rôle].
Sélectionne l'information critique pour ce profil ; adapte vocabulaire et priorités.
</Task>
```

## 3.3 — Cadre pédagogique  {#3.3}
```xml
<Task>
Transforme ce contenu en cadre pédagogique : modules progressifs, avec pour
chacun objectifs, concepts clés, exemples concrets.
</Task>
```

## 3.4 — Optimisation persuasive  {#3.4}
```xml
<Task>
Recadre ce contenu de façon persuasive : accroche forte, structure narrative,
arguments, déclencheurs émotionnels, appel à l'action explicite.
</Task>
```
