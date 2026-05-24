---
projet: "[Nom du Projet]"
type: dashboard
---

# Tableau de bord — Progression

> Cette note se met à jour automatiquement (plugin **Dataview** requis).
> Elle lit le `statut` dans le frontmatter de chaque livrable du workspace.

## État des livrables

```dataview
TABLE WITHOUT ID
  file.link AS "Livrable",
  etape AS "Étape",
  statut AS "Statut",
  derniere_mise_a_jour AS "Maj"
FROM "workspace"
WHERE type != "dashboard"
SORT etape ASC
```

## Reste à valider

```dataview
LIST
FROM "workspace"
WHERE statut != "Validé" AND type != "dashboard"
```

## Prochaines actions (tous livrables)

```dataview
TABLE WITHOUT ID
  file.link AS "Livrable",
  actions_suivantes AS "À faire"
FROM "workspace"
WHERE statut != "Validé" AND type != "dashboard"
SORT etape ASC
```

---

*Sans Dataview, cette note reste lisible : ouvrez simplement chaque fichier de
`workspace/` pour voir son statut dans le frontmatter.*
