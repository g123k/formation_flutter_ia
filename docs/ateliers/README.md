# Les ateliers, enregistrés

Pour une paire dont le quota ou le réseau lâche : chaque session jouée pour de vrai, et son diff.
Les déroulés donnent ce que l'agent a dit et fait, sans la sortie des commandes. Les chemins locaux en
ont été retirés. « (refusé) » marque une commande que les permissions ont bloquée.

| | Déroulé | Diff | Branche de départ |
|---|---|---|---|
| Atelier 1 | [les sept essais](atelier-1.md) | un par essai | `atelier-1` |
| Atelier 2 | [les deux bugs](atelier-2/transcript.md) | [solution](atelier-2/solution.diff) | `atelier-2` |
| Démo | [le bouton +](demo/transcript.md) | [solution](demo/solution.diff) | `demo` |
| Skill `add-screen` | [avec](panier/avec-skill.md), [sans](panier/sans-skill.md) | un par essai | `main` |

Un diff s'applique dans un clone neuf de sa branche, avec `git apply <fichier>`.

## Atelier 2

La fiche du casque, [avant](atelier-2/avant.png) et [après](atelier-2/apres.png). La commande : 422
(`product_id is required`), puis 201, avec le même geste.

## Démo

Dans cet essai, `AGENTS.md` ne disait pas encore de se connecter à l'app déjà lancée : l'agent en a
lancé une seconde. À l'atelier 2, avec la règle, il s'est connecté tout de suite.

## Skill `add-screen`

Une seule paire, qui ne montre pas d'avantage au skill. Les deux essais ont une page, une route, un
notifier Riverpod et un test : `AGENTS.md`, présent des deux côtés, le demandait déjà. Avec le skill,
l'agent s'en est tenu à ses cinq étapes : rien n'ouvre le panier ni n'y ajoute un produit, et il le
signale. Sans lui, il a ajouté les deux.

Ces deux essais datent d'avant la règle « toute donnée passe par un repository » d'`AGENTS.md` : leur panier
est dans un notifier. Ce n'est plus le modèle à suivre.
