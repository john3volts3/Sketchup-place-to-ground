# Place to Ground — SketchUp Extension

Extension pour SketchUp 2021 qui place les groupes et composants sélectionnés sur le plan du sol (Z=0).

## Fonctionnalité

Sélectionnez un ou plusieurs groupes/composants, puis lancez la commande depuis le menu. L'extension calcule le point le plus bas de chaque objet (bounding box) et le déplace verticalement pour que ce point soit à Z=0.

## Installation

1. Téléchargez le fichier `place_to_ground.rbz` depuis la section [Releases](../../releases)
2. Dans SketchUp : **Window > Extension Manager > Install Extension**
3. Sélectionnez le fichier `.rbz` téléchargé
4. Redémarrez SketchUp si nécessaire

## Utilisation

1. Sélectionnez un ou plusieurs groupes ou composants dans votre modèle
2. Menu **Extensions > Place to Ground**
3. Les objets sont déplacés pour reposer sur le plan du sol (Z=0)

![Avant / Après](docs/before-after.png)

## Compilation du .rbz

```bash
bash build.sh
```

Le fichier `dist/place_to_ground.rbz` est généré, prêt à être installé.

## Compatibilité

- SketchUp 2021 et versions ultérieures
- Windows / macOS

## Structure du projet

```
src/
  place_to_ground.rb          # Loader — enregistrement de l'extension
  place_to_ground/
    main.rb                    # Logique du plugin
build.sh                       # Script de build du .rbz
dist/                          # Sortie du build (non versionné)
```

## Licence

Ce projet est mis à disposition sans licence particulière. Usage personnel.

## Auteur

Daniel
