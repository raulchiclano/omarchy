# Recuperar el color de los iconos de la barra

En la VM de oficina con Qt 6.12, la barra transparente de Tokyo Night mostraba iconos negros sobre el fondo morado. Este complemento usa la barra de Omarchy y le indica qué paleta leer. En la VM se comprobó en pantalla que los iconos recuperaron el lavanda del tema (`#a9b1d6`). Queda pendiente comprobarlo en el portátil si aparece el mismo síntoma.

## Activación manual

Si los iconos se ven bien, basta con guardar esta referencia. Si aparecen negros, comprueba que existe `/usr/share/omarchy/shell/plugins/bar/Bar.qml`, la barra base de la que depende el complemento. Desde la raíz del repositorio, consulta primero la barra actual y anota su identificador por si quieres volver a ella.

```bash
jq -r '.bar.id // "omarchy.bar"' ~/.config/omarchy/shell.json
```

Para instalarlo por primera vez, ejecuta este bloque. Se detiene si ya hay una copia local.

```bash
(
  set -e
  test -r /usr/share/omarchy/shell/plugins/bar/Bar.qml
  plugin=raulchiclano.bar-lavanda
  destino="$HOME/.config/omarchy/plugins/$plugin"
  mkdir -p "$HOME/.config/omarchy/plugins"
  mkdir "$destino"
  cp "opcionales/barra-lavanda/$plugin/"{manifest.json,Lavanda.qml} "$destino/"
  omarchy-shell shell rescanPlugins
  omarchy bar use "$plugin"
)
```

Comprueba los iconos de la derecha. Si la barra aparece vacía al cambiar, ejecuta `omarchy restart shell` con la sesión desbloqueada. Ese paso completó la carga de los iconos en la VM.

Para volver a la barra estándar, ejecuta `omarchy bar use omarchy.bar`. Si antes usabas una barra personalizada, sustituye `omarchy.bar` por el identificador que anotaste.
