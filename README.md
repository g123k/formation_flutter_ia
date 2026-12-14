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

## Donner des yeux et des mains à son agent (facultatif)

Seulement pour l'atelier 2, qui se fait aussi sans. Lancez ces commandes dans `atelier_2`.

**Marionette** : l'agent touche l'app, et la regarde.

```bash
dart pub global activate marionette_mcp 1.0.0
```

La version doit être celle de `marionette_flutter`, dans `pubspec.yaml`. Le dossier des commandes de Dart
doit être dans le `PATH` : `~/.pub-cache/bin` sur Mac, `%LOCALAPPDATA%\Pub\Cache\bin` sous Windows.

**Flocon** : l'agent lit les requêtes. [Installez l'app](https://github.com/openflocon/Flocon/releases),
version 2.0.4 ou plus récente, et laissez-la ouverte : son serveur MCP s'arrête avec elle. Sur Mac,
autorisez-la dans Réglages > Confidentialité et sécurité. Elle a besoin d'`adb` dans le `PATH`, et ne
voit pas une app lancée dans Chrome.

Puis déclarez-les à votre agent :

| Agent | Marionette | Flocon |
|---|---|---|
| Claude Code | `claude mcp add --transport stdio marionette -- marionette_mcp` | `claude mcp add --transport http flocon http://localhost:9042/mcp` |
| Codex | `codex mcp add marionette -- marionette_mcp` | `codex mcp add flocon --url http://localhost:9042/mcp` |
| Antigravity | `agy mcp add marionette marionette_mcp` | `agy mcp add --type http flocon http://localhost:9042/mcp` |
| GitHub Copilot | Le fichier ci-dessous | Le fichier ci-dessous |

Pour GitHub Copilot, dans un fichier `.mcp.json` à la racine d'`atelier_2` :

```json
{
  "mcpServers": {
    "marionette": { "type": "stdio", "command": "marionette_mcp", "args": [], "tools": ["*"] },
    "flocon": { "type": "http", "url": "http://localhost:9042/mcp", "tools": ["*"] }
  }
}
```

Pour vérifier : lancez l'app, ouvrez une session, et demandez « Connecte-toi à l'app lancée, et dis-moi
ce qu'elle affiche. »

## Atelier 2 : deux bugs, et la preuve qu'ils sont corrigés

Dans `atelier_2`, les utilisateurs signalent deux problèmes. Vous avez les symptômes, pas les causes.

| Le symptôme | La preuve demandée |
|---|---|
| « La fiche du casque s'affiche mal. » | Une capture avant, une capture après |
| « Impossible de commander. » | La réponse de l'API avant, puis après, avec le même geste |

1. Lancez l'app, et laissez-la tourner.
2. Faites reproduire chaque problème **dans l'app**, avant toute correction. Par exemple :

   > Un problème est signalé dans l'app : « La fiche du casque s'affiche mal. » Reproduis-le dans l'app,
   > corrige-le, puis prouve que c'est réparé en refaisant le même geste.

3. Gardez la preuve d'avant, puis celle d'après.
4. Vérifiez que l'agent n'a pas modifié le serveur, qui appartient à une autre équipe. Cette commande ne
   doit rien afficher :

   ```bash
   git diff --stat packages/fake_api
   ```

5. S'il vous reste du temps : les tests passaient déjà avec les deux bugs. Pour chacun, faites écrire le
   test qui l'aurait vu. Remettez le bug : le test doit échouer.

Lire le code suffit peut-être à trouver la cause. Ce n'est pas une preuve : seule l'app le dit.

**Sans Marionette**, faites les gestes vous-même : donnez à l'agent la capture, et ce que le terminal de
`flutter run` affiche. Les requêtes et leurs réponses y sont, en entier.
