# homebrew-dbv-java-course

Tap de Homebrew de [DBV Java desde Cero](https://github.com/davidbuenov/dbv-java-course), un curso interactivo de Java en español como app de escritorio, con Java 25 incluido. Aquí solo está el cask; el código y el `.dmg` están en el repositorio del curso.

Hace falta un Mac con Apple Silicon (M1 o posterior).

## Instalar

Copia las dos líneas juntas en el Terminal:

```sh
brew install --cask davidbuenov/dbv-java-course/dbv-java-course &&
xattr -cr "/Applications/DBV Java desde Cero.app"
```

La segunda hace falta porque la app no está notarizada por Apple y macOS la bloquea la primera vez.

## Actualizar y desinstalar

```sh
brew upgrade --cask dbv-java-course
brew uninstall --cask dbv-java-course
```

MIT © 2026 David Bueno Vallejo.
