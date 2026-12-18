# Place to Ground — SketchUp Extension

*[English version below](#english-version)*

---

## Français

Extension pour SketchUp 2021 qui place les groupes et composants sélectionnés sur le plan du sol (Z=0).

### Pourquoi ce plugin ?

**Ce plugin est particulièrement utile pour l'impression 3D.** Une cause fréquente d'échec d'impression est que les objets ne sont pas correctement posés sur le plateau dans le fichier exporté. Un objet qui "flotte" même légèrement au-dessus du plateau, ou qui passe en dessous, peut provoquer des erreurs dans le slicer ou une impression ratée.

Avec **Place to Ground**, plus besoin de vérifier manuellement chaque objet : sélectionnez tous les objets à exporter, exécutez le plugin, et exportez l'esprit tranquille. Tous vos objets seront parfaitement posés sur le plateau.

### Utilisation

1. Sélectionnez les groupes ou composants à exporter pour l'impression 3D
2. Menu **Extensions > Place to Ground**
3. Tous les objets sont maintenant posés sur le plan du sol (Z=0)
4. Exportez votre fichier (STL, OBJ…) en toute confiance

### Installation

1. Téléchargez le fichier `place_to_ground.rbz` depuis la section [Releases](../../releases)
2. Dans SketchUp : **Window > Extension Manager > Install Extension**
3. Sélectionnez le fichier `.rbz` téléchargé
4. Redémarrez SketchUp si nécessaire

### Compatibilité

- SketchUp 2021 et versions ultérieures
- Windows / macOS

### Compilation du .rbz

```bash
bash build.sh
```

Le fichier `dist/place_to_ground.rbz` est généré, prêt à être installé.

### Structure du projet

```
src/
  place_to_ground.rb          # Loader — enregistrement de l'extension
  place_to_ground/
    main.rb                    # Logique du plugin
build.sh                       # Script de build du .rbz
dist/                          # Sortie du build (non versionné)
```

### Auteur

Daniel

---

## English version

SketchUp 2021 extension that places selected groups and components on the ground plane (Z=0).

### Why this plugin?

**This plugin is especially useful for 3D printing.** A common cause of failed prints is that objects are not properly sitting on the build plate in the exported file. An object floating even slightly above the plate — or clipping below it — can cause slicer errors or failed prints.

With **Place to Ground**, there is no need to manually check each object: select all the objects you want to export, run the plugin, and export with peace of mind. All your objects will be perfectly placed on the build plate.

### Usage

1. Select the groups or components you want to export for 3D printing
2. Menu **Extensions > Place to Ground**
3. All objects are now sitting on the ground plane (Z=0)
4. Export your file (STL, OBJ…) with confidence

### Installation

1. Download `place_to_ground.rbz` from the [Releases](../../releases) section
2. In SketchUp: **Window > Extension Manager > Install Extension**
3. Select the downloaded `.rbz` file
4. Restart SketchUp if needed

### Compatibility

- SketchUp 2021 and later
- Windows / macOS

### Building the .rbz

```bash
bash build.sh
```

Generates `dist/place_to_ground.rbz`, ready to install.

### Project structure

```
src/
  place_to_ground.rb          # Loader — extension registration
  place_to_ground/
    main.rb                    # Plugin logic
build.sh                       # Build script for .rbz
dist/                          # Build output (not versioned)
```

### Author

Daniel

## License

MIT — see [LICENSE](LICENSE).
