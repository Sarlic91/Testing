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

## Wenn der Switcher nicht in den Einstellungen erscheint

Manchmal cached KDE die Liste der Aufgabenumschalter. Dann:

```bash
kpackagetool6 --type KWin/WindowSwitcher --upgrade ./persona5-tabbox
kwin_x11 --replace >/dev/null 2>&1 &
```

Für Wayland stattdessen einmal ab- und wieder anmelden (oder den Plasma-Desktop neu starten).

## Diagnose: wird das Paket von KDE erkannt?

Prüfen, ob der Switcher registriert ist:

```bash
kpackagetool6 --type KWin/WindowSwitcher --list | rg -i persona5
```

Wenn nichts angezeigt wird, ist fast immer die Paketstruktur schuld. In diesem Repo ist jetzt explizit gesetzt:

- `KPackageStructure: "KWin/WindowSwitcher"` in `metadata.json`
- `X-KPackage-Structure=KWin/WindowSwitcher` in `metadata.desktop`

Danach erneut installieren/upgraden und KDE neu laden/anmelden.

