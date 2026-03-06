# Persona 5 Style Alt+Tab for KDE (Nobara)

Dieses Repo enthält einen **KWin Window-Switcher** für KDE Plasma mit Comic-/Persona-Optik:

- abgedunkelter Hintergrund
- diagonal angeordnete Vorschau-Karten
- aktive App groß und farblich hervorgehoben in der Mitte
- links/rechts jeweils bis zu zwei inaktive Apps in grauer Darstellung
- zyklisches Durchschalten (wie Standard-Alt+Tab)
- `X`-Button für das Schließen der aktuell markierten App

## Installation

```bash
cd /workspace/Testing
kpackagetool6 --type KWin/WindowSwitcher --install ./persona5-tabbox
```

Falls bereits installiert:

```bash
kpackagetool6 --type KWin/WindowSwitcher --upgrade ./persona5-tabbox
```

## Aktivieren in KDE

1. **Systemeinstellungen → Fensterverwaltung → Aufgabenumschalter**
2. Als Visualisierung **Persona 5 Style Task Switcher** auswählen.
3. Anwenden.

## Hinweise

- Getestet als QML-basierter Switcher für Plasma 6.
- Falls `kpackagetool6` fehlt: Paket `plasma-workspace`/`kwin` installieren (distributionsabhängig).
