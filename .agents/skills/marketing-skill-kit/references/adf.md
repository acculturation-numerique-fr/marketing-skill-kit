# Référence : Agentic Document Format (ADF)

L'ADF rend un fichier Markdown co-éditable par un humain et un agent. Chaque
livrable `workspace/*.md` repose sur **4 piliers**.

## 1. Frontmatter YAML — l'état et la mémoire
En tête de fichier, entre `---`. Contient : `projet`, `phase`, `etape`,
`derniere_mise_a_jour`, `statut` (`En cours` | `À Valider` | `Validé`),
`actions_suivantes`. C'est ce que l'agent lit en premier pour se localiser.

## 2. Balises pseudo-XML — l'API d'écriture ciblée
Isolent des blocs précis (`<identite>`, `<constat>`…). L'agent **n'écrit qu'à
l'intérieur** de ces balises : pas de réécriture complète, pas de corruption des
annotations de l'utilisateur, économie de tokens.

## 3. Commentaires HTML — instructions invisibles
`<!-- INSTRUCTION : … -->` guide l'utilisateur sans polluer le rendu Markdown
(Obsidian, GitHub… les masquent).

## 4. Checklist HITL — la validation humaine
Cases `- [ ]` en bas de document + un bloc `Commentaires`. L'humain coche pour
valider ; l'agent ne coche jamais. Si le bloc commentaires contient du texte,
l'agent le traite en priorité puis le vide.

## Boucle de validation

```
Agent propose un brouillon dans les balises XML
        │
        ▼
Utilisateur relit ──► commentaires ? ──oui──► agent corrige la balise, vide le bloc
        │                                              │
        └──non──► coche les cases ◄─────────────────────┘
                       │
                  toutes cochées ? ──oui──► statut = "Validé", étape suivante
```
