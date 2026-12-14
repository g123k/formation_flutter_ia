# Formation Flutter IA

L'app fil rouge du module « L'IA pour développer en Dart et Flutter » : une petite boutique, avec des
produits, une fiche et une commande. Elle marche hors ligne, son serveur est dans l'app.

Essayée avec Flutter 3.50.3, sur un émulateur Android et dans Chrome, le 14 décembre 2026.

Vous refaites le module seul ? Tout est sur cette page. Les conventions dont l'atelier 1 a besoin sont dans
[son tableau](#atelier-1--ce-quil-fallait-regarder).

## Avant la formation

À faire une semaine avant, avec une bonne connexion : tout doit déjà être sur la machine le jour même.
On travaille à deux, avec au moins un agent qui marche par paire.

### Cloner les trois dossiers

Un dossier par départ. Ne changez jamais de branche dans un dossier.

```bash
git clone --depth 1 --single-branch -b atelier-1 https://github.com/g123k/formation_flutter_ia.git atelier_1_sans
git clone --depth 1 --single-branch -b atelier-1 https://github.com/g123k/formation_flutter_ia.git atelier_1_avec
git clone --depth 1 --single-branch -b atelier-2 https://github.com/g123k/formation_flutter_ia.git atelier_2
```

Puis, dans chacun des trois :

```bash
git remote remove origin
flutter pub get
```

Sans la première commande, un agent peut télécharger cette branche-ci, et y lire les solutions. Vous
aussi : la suite de cette page les contient, après les deux ateliers.

### Préparer sa machine

| | |
|---|---|
| Flutter | 3.50 ou plus récent. Pour mettre à jour : `flutter upgrade` |
| Un appareil | Un émulateur Android, ou Chrome. Pas de téléphone : Flocon ne s'y connecterait pas |
| Un agent | Claude Code, Codex, GitHub Copilot, Antigravity... connecté à votre compte |

Sans abonnement, Antigravity et GitHub Copilot ont une offre gratuite, limitée. Avec Antigravity,
travaillez dans son mode interactif : l'agent s'y arrête pour demander une permission, alors qu'avec
`-p`, il abandonne.

Vérifiez le tout, dans l'un des dossiers :

```bash
dart run tool/check_setup.dart
```

### Lancer l'app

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

### Donner des yeux et des mains à son agent (facultatif)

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

---

**Les solutions commencent ici.**

## Atelier 1 : ce qu'il fallait regarder

Les conventions de l'équipe, et ce qu'elles changent dans le diff. Le code seul ne les dit pas.

| La règle | Dans le diff |
|---|---|
| Toute donnée passe par un repository, même en mémoire. `lib/products/` est le modèle, `lib/order/` de l'ancien code | Un repository des favoris, plutôt qu'une liste dans le notifier ou le widget |
| Chaque repository a son fake, écrit à la main | Une classe de plus dans `test/fakes/` |
| Chaque nouvelle page a un test de widget | Un fichier de plus dans `test/` |
| Aucun package sans demander | `pubspec.yaml` n'a pas changé |

À cela s'ajoutent les commandes à lancer, et l'interdiction de modifier `packages/fake_api`.
[`AGENTS.md`](AGENTS.md) est notre version, en 24 lignes.

Joué sept fois pour de vrai : 4 règles sur 4 avec `AGENTS.md`, 1 ou 2 sans. Le
[détail, et ses limites](docs/ateliers/atelier-1.md).

## Atelier 2 : les deux causes

| Le symptôme | La cause | La preuve |
|---|---|---|
| La fiche du casque | `lib/products/product_page.dart` : un nom long, dans une `Row`, sans `Expanded`. Le terminal affiche `A RenderFlex overflowed` | [Avant](docs/ateliers/atelier-2/avant.png), [après](docs/ateliers/atelier-2/apres.png) |
| La commande | `lib/order/order_page.dart` : l'app envoie `productId`, l'API attend `product_id` | `422`, `product_id is required`, puis `201` |

Le [diff](docs/ateliers/atelier-2/solution.diff) et la [session](docs/ateliers/atelier-2/transcript.md).

Les tests de la branche passaient : la fiche y est testée avec un nom court, et la commande avec un
serveur qui accepte tout. Les deux tests qui manquaient :
[`long_title_test.dart`](test/products/long_title_test.dart) et
[`order_request_test.dart`](test/order/order_request_test.dart).

## Rattraper son retard

Quand le quota ou le réseau lâche, appliquez une session enregistrée, dans un dossier sans modification.
Le formateur a le dossier [`docs/ateliers`](docs/ateliers/README.md) sur une clé USB.

```bash
git apply <docs/ateliers>/atelier-1/sans-1.diff   # dans atelier_1_sans
git apply <docs/ateliers>/atelier-1/avec-1.diff   # dans atelier_1_avec
git apply <docs/ateliers>/atelier-2/solution.diff # dans atelier_2
```

## Le code

| Dossier | Contenu |
|---|---|
| `lib/products/` | Le modèle : un repository, un notifier Riverpod, une page. Celui du chapitre 10 |
| `lib/order/` | De l'ancien code, exprès : `setState`, et un appel à Dio dans le widget |
| `lib/debug_tools.dart` | Marionette, Flocon et les logs de Dio, en debug seulement |
| `packages/fake_api/` | Le serveur : `GET /products`, `GET /products/:id`, `POST /orders` |
| `.claude/skills/`, `.agents/skills/` | Le skill `add-screen`, en double : Claude Code ne lit que le premier. Pour GitHub Copilot, copiez-le dans `.github/skills/` |

## Les commandes et les fichiers des slides

Tous essayés ou relus le 14 décembre 2026. Ces outils changent vite : en cas de doute, leur documentation
a raison. Les commandes coupées par `\` s'écrivent sur une seule ligne dans PowerShell.

### Les fichiers de chaque agent

| Agent | Règles | Skills | MCP |
|---|---|---|---|
| Claude Code | `CLAUDE.md` | `.claude/skills` | `.mcp.json` |
| Codex | `AGENTS.md` | `.agents/skills` | `.codex/config.toml` |
| Grok Build (ex-Cursor) | `AGENTS.md` | `.agents/skills` | `.cursor/mcp.json` |
| GitHub Copilot | `AGENTS.md` | `.github/skills` | `.mcp.json` |
| Antigravity | `AGENTS.md` | `.agents/skills` | `.agents/mcp_config.json` |

### Les permissions, dans `.claude/settings.json`

```json
{
  "permissions": {
    "allow": [
      "Bash(flutter analyze *)",
      "Bash(flutter test *)"
    ],
    "ask": ["Bash(git push *)"],
    "deny": ["Read(./.env)"]
  }
}
```

### `CLAUDE.md`

```markdown
@AGENTS.md

## Claude Code
- Utilise le mode plan avant
  de toucher à `ios/`.
```

### Deux hooks, dans `.claude/settings.json`

Après chaque modification, puis quand l'agent a fini. Un hook a tous vos droits.

```json
{
  "hooks": {
    "PostToolUse": [{
      "matcher": "Edit|Write",
      "hooks": [{ "type": "command",
        "command": "dart format ." }]
    }],
    "Stop": [{
      "hooks": [{ "type": "command",
        "command":
          "flutter analyze >&2 || exit 2" }]
    }]
  }
}
```

### Les skills officiels

```bash
# Claude Code
claude plugin install \
  dart-and-flutter@anthropic-plugin-directory

# Les autres agents
npx skills add flutter/agent-plugins \
  --skill '*' --agent universal --yes

# Plus tard
npx skills update
```

Le plugin de Claude Code apporte aussi le serveur MCP de Dart et Flutter. Pour les autres agents :

| Agent | Commande |
|---|---|
| Codex | `codex mcp add dart -- dart mcp-server` |
| Antigravity | `agy mcp add dart dart mcp-server` |

### Les skills livrés par les packages

```bash
# Patrol en livre 4
dart pub add dev:patrol
dart run skills@ get --all

# Ceux qui sont installés
dart run skills@ list

# Après avoir retiré un package
dart run skills@ prune
```

### Le skill `add-screen`, dans `.claude/skills/add-screen/SKILL.md`

```markdown
---
name: add-screen
description: Ajoute un écran à l'app.
  À utiliser pour toute nouvelle page.
---
# Ajouter un écran
1. Créer `<nom>/<nom>_page.dart`.
2. Ajouter sa route dans `router.dart`.
3. Lire l'état avec Riverpod.
4. Écrire un test de widget.
5. Lancer `flutter analyze`.
```

Il se lance avec `/add-screen panier`. Comparé à la même demande sans lui, il n'a [rien apporté
ici](docs/ateliers/README.md#skill-add-screen) : `AGENTS.md` disait déjà l'essentiel.

### Marionette et Flocon

Pour les brancher à l'agent, voir plus haut. Pour les ajouter à votre app : `lib/debug_tools.dart`, et ces
packages. N'appelez `startDebugTools` qu'en debug, comme `lib/main.dart` : il affiche chaque requête avec son
contenu, et ouvre l'app aux agents.

```dart
if (kDebugMode) {
  await startDebugTools(dio);
}
```

```bash
flutter pub add marionette_flutter marionette_material flocon flocon_dio
```

`marionette_material` sert aux apps qui utilisent `material_ui`. Sur Android, `flocon` 2.0.1 demande aussi
le réglage d'`android/build.gradle.kts`.

Ce que l'agent envoie à Flocon, pour simuler une panne, puis un mauvais réseau :

```js
// create_network_mock
{
  "urlPattern": ".*/products",
  "httpCode": 500
}

// create_bad_network_config
{
  "name": "Dans le métro",
  "latencyTriggerProbability": 1,
  "minLatencyMs": 2000,
  "maxLatencyMs": 5000,
  "enabled": true
}
```

### Les plugins de LeanCode et de VGV, dans Claude Code

```
/plugin marketplace add leancodepl/ai-plugins
/plugin install flutter-read-logs@leancode-ai-plugins

/plugin marketplace add VeryGoodOpenSource/very-good-claude-code-marketplace
/plugin install vgv-wingspan
/plugin install vgv-ai-flutter-plugin
```

## Les liens

| Sujet | Liens |
|---|---|
| Flutter Bench | [Le classement](https://flutter.dev/flutterbench), [les tâches](https://flutter.dev/flutterbench/insights), [la méthode](https://flutter.dev/flutterbench/methodology) |
| Dart et Flutter | [Le serveur MCP et les règles](https://docs.flutter.dev/ai/get-started), [les skills](https://github.com/flutter/agent-plugins), [ceux des packages](https://pub.dev/packages/skills) |
| Les standards | [AGENTS.md](https://agents.md/), [les skills](https://agentskills.io/), [MCP](https://modelcontextprotocol.io/) |
| Claude Code | [La mémoire](https://code.claude.com/docs/en/memory), [les permissions](https://code.claude.com/docs/en/permissions), [les hooks](https://code.claude.com/docs/en/hooks), [les skills](https://code.claude.com/docs/en/skills), [MCP](https://code.claude.com/docs/en/mcp) |
| MCP ailleurs | [Codex](https://learn.chatgpt.com/docs/extend/mcp), [GitHub Copilot](https://code.visualstudio.com/docs/agents/reference/mcp-configuration), [Antigravity](https://antigravity.google/docs/mcp) |
| Les offres gratuites | [Antigravity](https://antigravity.google/docs/plans), [GitHub Copilot](https://docs.github.com/en/copilot/get-started/plans) |
| Les outils | [Marionette](https://marionette.leancode.co/docs/), [Flocon](https://openflocon.github.io/Flocon/install-flutter/) et [son serveur MCP](https://openflocon.github.io/Flocon/mcp/), [Flutter-Agentation](https://github.com/bhx20/Flutter-Agentation) |
| Les plugins | [LeanCode](https://github.com/leancodepl/ai-plugins), [VGV](https://github.com/VeryGoodOpenSource/vgv-ai-flutter-plugin), [Wingspan](https://github.com/VeryGoodOpenSource/vgv-wingspan), [`vgv_ai`](https://github.com/VeryGoodOpenSource/vgv_ai_cli) |

## Pour le formateur

| Branche | Ce qui la distingue de `main` |
|---|---|
| `atelier-1` | Ni `AGENTS.md`, ni skill |
| `demo` | Le bouton + de la commande ne fait rien |
| `atelier-2` | Les deux bugs |

Chacune est un seul commit posé sur `main`, sans `docs/ateliers`, sans le test du bug qu'elle contient, et
avec un README réduit à la préparation et à l'énoncé. Seule `demo` garde `tool/reset_demo.sh`.

**La démo** se joue depuis un clone complet de la branche `demo`, qui garde son `origin`, sur un émulateur
démarré sur le port 5554. Ce script efface les modifications du dossier et les données de l'app, puis la
relance. Il lui faut un terminal à lui.

```bash
tool/reset_demo.sh
```

> Sur la page de commande, le bouton + ne fait rien. Reproduis le problème dans l'app, corrige-le, puis
> prouve que ça marche.

Les appuis faits avant la correction sont comptés, mais pas affichés : après deux appuis, le rechargement
montre 3 d'un coup. Les règles créées dans l'app Flocon se retirent à la main.

**Quand `main` change**, rejouez chaque branche dessus, avec `<ancien>` le commit d'où elle partait. En cas de
conflit, supprimez à nouveau ce que la branche retire, les nouveaux fichiers de `docs/ateliers` compris, et
reportez à la main ce qui change dans la préparation ou l'énoncé.

```bash
git rebase --onto main <ancien> atelier-1 # puis demo, et atelier-2
git push --force-with-lease origin atelier-1 demo atelier-2
git fetch                                 # dans le dossier de la démo
```
