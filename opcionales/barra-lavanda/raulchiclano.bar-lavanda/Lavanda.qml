import qs.Commons as Omarchy
import "file:///usr/share/omarchy/shell/plugins/bar" as Builtin

Builtin.Bar {
  themeForeground: Omarchy.Color.bar.text
  themeContrastForeground: Omarchy.Color.background
  transparentForeground: Omarchy.Color.bar.text
  background: Omarchy.Color.bar.background
  urgent: Omarchy.Color.bar.active
}
