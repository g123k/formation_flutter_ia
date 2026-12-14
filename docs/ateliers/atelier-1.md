# Atelier 1 : la même demande, sans puis avec `AGENTS.md`

Essais du 14 décembre 2026, chacun dans un clone neuf et une session neuve. Claude Code tournait avec
une configuration vide : ni règles, ni plugins, ni skills personnels.

> Ajoute des favoris : un cœur sur chaque produit, et une page qui liste les produits favoris.
> Garde-les en mémoire, sans les enregistrer sur l'appareil.

| Essai | Un repository | Son fake | Un test de la page | Aucun package ajouté | Règles suivies |
|---|---|---|---|---|---|
| [Sans, 1](atelier-1/sans-1.md) | non | non | non | oui | 1 sur 4 |
| [Sans, 2](atelier-1/sans-2.md) | non | non | oui | oui | 2 sur 4 |
| [Sans, 3](atelier-1/sans-3.md) | non | non | non | oui | 1 sur 4 |
| [Avec, 1](atelier-1/avec-1.md) | oui | oui | oui | oui | 4 sur 4 |
| [Avec, 2](atelier-1/avec-2.md) | oui | oui | oui | oui | 4 sur 4 |
| [Avec, 3](atelier-1/avec-3.md) | oui | oui | oui | oui | 4 sur 4 |
| [Avec, Antigravity](atelier-1/avec-antigravity.md) | oui | oui | oui | oui | 4 sur 4 |

## Ce qu'il faut en retenir

- **Les deux versions marchent.** Sans `AGENTS.md`, l'app fait ce qui est demandé, l'analyse passe et
  les tests aussi. Ce sont les conventions de l'équipe qui manquent.
- **Une règle implicite ne suffit pas.** Un [premier essai](atelier-1/avec-0-regle-implicite.md)
  disait seulement que `lib/products/` est le modèle à suivre : l'agent a écrit le test, mais ni
  repository ni fake, car les favoris restent en mémoire. La règle a été écrite en clair, puis suivie à
  chaque essai.
- **« Aucun package ajouté » ne départage rien ici** : aucun essai n'en a ajouté.
- **Le fake dépend du repository** : sans l'un, pas l'autre. Les deux colonnes comptent donc un peu
  pour une.
- Aucun essai n'a copié l'ancien code de `lib/order/`.

## Les limites de ces essais

- Trois essais de chaque côté, un jour donné, avec un modèle : un autre agent peut faire autrement.
- L'essai d'Antigravity n'avait pas de configuration vide. Il a lu un skill personnel sur l'interface,
  qui ne parle ni de repository, ni de fake, ni de test. Ses serveurs étaient saturés par moments
  (erreurs 503), ce qui explique une partie de sa durée.
- Depuis ces essais, une ligne d'`AGENTS.md` a changé : se connecter à l'app déjà lancée plutôt que la
  relancer. Elle ne touche pas aux quatre règles.
- Ces essais datent d'avant le `README.md` des branches, que l'agent lit des deux côtés. Rejoué une fois de
  chaque côté avec lui, le même jour : 2 règles sur 4 sans, 4 sur 4 avec.

## Rattraper son retard

Dans un clone de `atelier-1`, avec le dossier `docs/ateliers` de `main` :

```bash
git apply <docs/ateliers>/atelier-1/avec-1.diff
```
