# Formation Flutter IA

L'app fil rouge du module « L'IA pour développer en Dart et Flutter » : une petite boutique, avec des
produits, une fiche et une commande. Elle marche hors ligne, son serveur est dans l'app.

## Préparer sa machine

| | |
|---|---|
| Flutter | 3.50 ou plus récent. Pour mettre à jour : `flutter upgrade` |
| Un appareil | Un émulateur Android, ou Chrome. Pas de téléphone : Flocon ne s'y connecterait pas |
| Un agent | Claude Code, Codex, GitHub Copilot, Antigravity... connecté à votre compte |

Sans abonnement, Antigravity et GitHub Copilot ont une offre gratuite, limitée. Avec Antigravity,
travaillez dans son mode interactif : l'agent s'y arrête pour demander une permission, alors qu'avec
`-p`, il abandonne.

Puis, dans chaque dossier :

```bash
git remote remove origin
flutter pub get
dart run tool/check_setup.dart
```

## Lancer l'app

Une fois dans chaque dossier, jusqu'à voir la liste des produits : le premier lancement télécharge ce qui
manque.

```bash
# Sur un émulateur. Son nom est donné par : flutter devices
flutter run -d emulator-5554 --vmservice-out-file=.dart_tool/vmservice.txt

# Dans Chrome
flutter run -d chrome --no-web-resources-cdn --vmservice-out-file=.dart_tool/vmservice.txt
```

`--vmservice-out-file` écrit l'adresse de l'app dans un fichier, où l'agent la trouvera.
`--no-web-resources-cdn` permet à Chrome de s'en passer, du réseau.

## Atelier 1 : la même demande, sans puis avec `AGENTS.md`

Vous donnez la même demande à l'agent dans deux dossiers identiques, à un fichier près.

> Ajoute des favoris : un cœur sur chaque produit, et une page qui liste les produits favoris.
> Garde-les en mémoire, sans les enregistrer sur l'appareil.

1. Dans `atelier_1_sans`, ouvrez une session et donnez la demande. Laissez l'agent travailler.
2. Pendant ce temps, dans `atelier_1_avec`, écrivez `AGENTS.md` à la racine, à la main : les commandes du
   projet, et les conventions de l'équipe que le code ne dit pas. Le formateur vous les donne. Moins de 25
   lignes. Pour Claude Code, ajoutez un `CLAUDE.md` d'une seule ligne : `@AGENTS.md`.
3. Dans `atelier_1_avec`, ouvrez une nouvelle session, et donnez la même demande, mot pour mot.
4. Comparez. Dans chaque dossier :

   ```bash
   git add -N .
   git diff -- lib test pubspec.yaml
   ```

5. Lancez les deux apps, l'une après l'autre.

Une seule session à la fois, avec une offre gratuite ? Écrivez `AGENTS.md` d'abord, puis lancez la session
« avec ». Pour l'autre côté, le formateur a une session enregistrée.
