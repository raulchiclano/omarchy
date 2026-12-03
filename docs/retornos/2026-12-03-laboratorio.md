# Laboratorio · 3 de diciembre de 2026

## Sensibilidad del ratón en la VM de oficina

El valor elegido es **0,45**. Está guardado en la configuración personal de Hyprland de la VM, en `~/.config/hypr/input.lua`. Tras recargar, Hyprland confirmó `0.450000` y la configuración pasó sin errores.

El portátil conserva su propia sensibilidad. Este ajuste queda fuera del instalador compartido. Para recuperarlo en la VM, el bloque comprueba la marca de arranque de Try Omarchy antes de activarse.

```lua
do
  local file = io.open("/proc/cmdline", "r")
  if file then
    local options = " " .. (file:read("*l") or "") .. " "
    file:close()
    if options:find(" omarchy.qemu=1 ", 1, true) then
      hl.config({ input = { sensitivity = 0.45 } })
    end
  end
end
```
