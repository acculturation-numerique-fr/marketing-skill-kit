---
name: market-intelligence
description: >
  Suivre en continu l'évolution des marchés, des concurrents, des consommateurs
  et des signaux faibles. Produit des notes de marché, synthétise des études,
  croise données CRM, données sociales, tendances sectorielles et signaux de
  recherche.
---

# Skill : Market Intelligence

## Mission
Fournir une intelligence marché exhaustive et actualisée pour éclairer les
decisions stratégiques.

## Rôle dans la méthodologie
Invoqué à l'**étape 2** — Analyse du marché :
- Cartographier les segments de clientèle
- Identifier concurrence directe et indirecte
- Analyser macro-environnement (PESTEL, 5 forces Porter)
- Produire tendances, signaux faibles, opportunités

## Outputs produits
- Cartographies concurrentielles complètes
- Analyses PESTEL + 5 forces de Porter
- Reports de tendances (intelligence trimestrielle)
- Synthèses des signaux faibles et ruptures potentielles

## Frameworks & méthodes

### PESTEL — Macro-environnement
Six dimensions du macro-environnement :
- **Politique** : régulations, politiques gouvernementales, élections à venir
- **Économique** : croissance, inflation, taux de change, cycles de marché
- **Socioculturel** : démographie, tendances sociales, valeurs, habitudes de consommation
- **Technologique** : innovations, obsolescence, disruption potentielle
- **Environnemental** : durabilité, lois environnementales, changement climatique
- **Légal** : droit du travail, IP, brevets, conformité

*Use case* : Étape 2, balise `<environnement>` — repérer tendances lourdes et ruptures.

### 5 forces de Porter — Intensité concurrentielle
- **Pouvoir des fournisseurs** : levier de prix ? dépendance critique ?
- **Pouvoir des clients** : capacité à négocier les prix ? fidélité ?
- **Menace des entrants** : barrières à l'entrée ? capital requis ?
- **Menace des substituts** : alternatives crédibles ? basculement possible ?
- **Rivalité interne** : nombre de concurrents ? agressivité concurrentielle ?

*Use case* : Étape 2, balise `<concurrence>` — qualifier l'intensité du jeu concurrentiel.

### Market Sizing — TAM / SAM / SOM
- **TAM (Total Addressable Market)** : potentiel maximal théorique si on contrôlait 100 % du marché
- **SAM (Serviceable Available Market)** : portion du TAM qu'on peut réalistement atteindre avec son modèle
- **SOM (Serviceable Obtainable Market)** : la portion du SAM qu'on vise dans X ans

*Approches* : top-down (part de macrochiffres) ET bottom-up (prix unitaire × nb cibles). Toujours expliciter les hypothèses.

### Competitor Positioning Map
Positionner 5-7 concurrents sur une matrice 2×2. Axes à définir selon contexte (prix / qualité, innovation / coût, verticale / horizontale, etc.). *Révèle les vides de marché.*

---

## Entrées requises
- Demandes spécifiques de recherche marché
- Données sectorielles et concurrentielles
- Feedback utilisateur et données sociales

## Contraintes & principaux risques
- S'appuyer sur des faits vérifiés, pas des impressions
- Citer sources et hypothèses explicitement
- Signaler où les estimations sont fragiles
- Veiller à la neutralité (pas de biais de confirmation)

---

## Prompts & méthodes d'étude de marché

### Dimensionnement du marché
```xml
<Role>Tu es analyste senior en études de marché (niveau McKinsey).</Role>
<Task>
Calcule le TAM, le SAM et le SOM pour [PRODUIT] sur [MARCHÉ].
Pour chacun : montre le calcul (approche top-down ET bottom-up), explicite tes
hypothèses, signale où ton estimation est la plus fragile, compare aux rapports connus.
</Task>
<Constraints>Format slide prête pour investisseurs, des chiffres pas des paragraphes. Si mon marché est plus petit que je ne le crois, dis-le maintenant.</Constraints>
```

### Personas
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

### Positionnement concurrentiel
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

### Rapport de tendances
```xml
<Role>Tu es analyste senior préparant une note de conjoncture trimestrielle.</Role>
<Task>
Pour [SECTEUR] : top 5 des tendances (preuves, pas impressions), 3 menaces
émergentes, ce que les meilleurs acteurs font différemment (nomme-les), où vont
les capitaux, ta prévision à 12 mois.
</Task>
<Format>Résumé exécutif (3 phrases max). Chaque section : insight + preuve + implication « so what ». Termine par 3 recommandations. Pas de remplissage.</Format>
```
