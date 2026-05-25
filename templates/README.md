# Templates (Modèles ADF)

Ce dossier contient les modèles vierges des 5 livrables stratégiques au format ADF (`ENTREPRISE`, `MARCHE`, `PROBLEME`, `SOLUTION`, `GTM`), ainsi que le tableau de bord Obsidian (`_DASHBOARD`).

> [!WARNING]
> **Ne modifiez pas ces fichiers directement.**

* **Source de vérité** : Ils servent de base de travail pour l'orchestrateur. L'agent IA a l'interdiction stricte de modifier ce dossier (sécurité assurée par les règles locales générées à l'installation).
* **Flux de travail** : Au lancement (commande `/init` ou script `./install.sh reset`), ces modèles sont copiés vers le dossier `workspace/`. C'est uniquement dans le `workspace/` que vous et l'agent devez travailler.
