# Laboratorio · 3 de diciembre de 2026

## Sensibilidad del ratón en la VM de oficina

El valor elegido es **0,60**. Está guardado en la configuración personal de Hyprland de la VM, en `~/.config/hypr/input.lua`. Tras recargar, Hyprland confirmó `0.600000` y la configuración pasó sin errores.

El portátil conserva su propia sensibilidad. Este ajuste queda fuera del instalador compartido. Para recuperarlo en la VM, el bloque comprueba la marca de arranque de Try Omarchy antes de activarse.

```lua
do
  local file = io.open("/proc/cmdline", "r")
  if file then
    local options = " " .. (file:read("*l") or "") .. " "
    file:close()
    if options:find(" omarchy.qemu=1 ", 1, true) then
      hl.config({ input = { sensitivity = 0.60 } })
    end
  end
end
```

## Iconos lavanda de la barra

La VM tiene activa una corrección local para que la barra use la paleta de Omarchy con Qt 6.12. El repositorio conserva los dos archivos probados y la [guía de activación manual](../../opcionales/barra-lavanda/README.md). En el portátil se aplicará solo si aparece el mismo problema.
