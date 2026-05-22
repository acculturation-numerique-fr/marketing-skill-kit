# Prompts — Études de marché et stratégie

Prompts experts (posture cabinet de conseil). Ancres référencées depuis `methodologie.yaml`.

---

## Dimensionnement du marché  {#sizing}
```xml
<Role>Tu es analyste senior en études de marché (niveau McKinsey).</Role>
<Task>
Calcule le TAM, le SAM et le SOM pour [PRODUIT] sur [MARCHÉ].
Pour chacun : montre le calcul (approche top-down ET bottom-up), explicite tes
hypothèses, signale où ton estimation est la plus fragile, compare aux rapports connus.
</Task>
<Constraints>Format slide prête pour investisseurs, des chiffres pas des paragraphes. Si mon marché est plus petit que je ne le crois, dis-le maintenant.</Constraints>
```

## Personas  {#personas}
```xml
<Role>Tu es chercheur en insights consommateurs.</Role>
<Task>
Construis 3 personas pour [PRODUIT] dans [SECTEUR]. Pour chacun :
- démographie + psychographie (que lit-il, suit-il, à qui fait-il confiance) ;
- déclencheur d'achat : quel événement le pousse à chercher une solution ;
- processus de décision : qui d'autre influence l'achat ;
- objection n°1 : sa première raison de dire non ;
- les phrases exactes qu'il emploierait pour décrire son problème.
</Task>
<Constraints>Pas de persona générique. Fonde tout sur des comportements, pas la démographie. Chaque persona doit suggérer un canal d'acquisition différent.</Constraints>
```

## Positionnement concurrentiel  {#positionnement}
```xml
<Role>Tu es analyste en intelligence concurrentielle.</Role>
<Task>
Analyse [5-7 CONCURRENTS]. Pour chacun : positionnement réel (ce que les clients
croient, pas le discours), modèle de prix, plus grande faiblesse (avis publics),
segment ignoré.
Puis place-les sur une matrice 2x2 ; choisis les deux axes qui révèlent le plus
grand vide de marché.
</Task>
<Constraints>Dis-moi où est l'espace libre et quel positionnement permettrait de le gagner.</Constraints>
```

## Rapport de tendances  {#tendances}
```xml
<Role>Tu es analyste senior préparant une note de conjoncture trimestrielle.</Role>
<Task>
Pour [SECTEUR] : top 5 des tendances (preuves, pas impressions), 3 menaces
émergentes, ce que les meilleurs acteurs font différemment (nomme-les), où vont
les capitaux, ta prévision à 12 mois.
</Task>
<Format>Résumé exécutif (3 phrases max). Chaque section : insight + preuve + implication « so what ». Termine par 3 recommandations. Pas de remplissage.</Format>
```

## SWOT croisée  {#swot}
```xml
<Role>Tu es stratège d'entreprise, conseil en positionnement concurrentiel.</Role>
<Task>
Entreprise [X], secteur [Y], top 3 concurrents [Z]. Mène un SWOT actionnable :
- FORCES : ce que les concurrents ne peuvent pas copier sous 12 mois ;
- FAIBLESSES : la vraie raison pour laquelle les clients choisissent un concurrent ;
- OPPORTUNITÉS : le changement de marché en cours qu'on n'exploite pas ;
- MENACES : scénarios précis qui pourraient nous tuer sous 2 ans.
Puis matrice 2x2 : Forces×Opportunités = attaque ; Faiblesses×Menaces = survie.
</Task>
<Constraints>Termine par : « Si je ne pouvais faire qu'UNE chose ce trimestre, ce serait ___ » et défends-le.</Constraints>
```

## Faisabilité d'entrée  {#faisabilite}
```xml
<Role>Tu es consultant en entrée de marché (expansion de grands groupes).</Role>
<Task>
Entrer sur [MARCHÉ]. Activité actuelle [X], atouts [Y], budget [Z].
1. Score d'attractivité (1-10). 2. Légitimité à gagner (honnête si « aucune »).
3. Top 3 barrières + coût. 4. Capacités manquantes. 5. Seuil de rentabilité (réaliste).
6. Critères d'abandon.
</Task>
<Constraints>Si c'est une mauvaise idée, dis-le. Je préfère l'entendre de toi que le voir dans mon P&L.</Constraints>
```

## Validation de la demande  {#validation}
```xml
<Role>Tu es conseiller lean startup (100+ idées validées).</Role>
<Task>
Idée [X], client [Y], prix [Z].
1. PROBLÈME (vitamine/antidouleur/chirurgie). 2. SOLUTION (vs contournement actuel,
coût de changement). 3. CONSENTEMENT À PAYER. 4. Expérience de 7 jours, 0-500 €
(vrais signaux d'achat, pas des sondages). 5. Critères d'abandon.
</Task>
<Constraints>Sois impitoyable. La plupart des idées doivent mourir avant la moindre ligne de code. La mienne en fait-elle partie ?</Constraints>
```

## Plan de lancement GTM  {#gtm}
```xml
<Role>Tu es un Campaign Planner senior qui conçoit des plans de lancement go-to-market.</Role>
<Task>
À partir de la solution validée (SOLUTION.md) et du marché (MARCHE.md), construis le plan de lancement :
1. Customer Journey : étapes de la prise de conscience à la fidélisation, moments de vérité, frictions, canal par étape.
2. Écosystème éditorial : actifs à produire (landing, social, emails), angle de chacun, cohérent avec le positionnement.
3. Leviers d'activation : priorisés en Impact/Effort, répartis sur acquisition → activation → conversion → rétention → fidélisation.
</Task>
<Format>Relie toujours offre × cible × canal × message. Aucun levier générique : ancre chaque recommandation dans un segment et un job identifiés en amont.</Format>
```
