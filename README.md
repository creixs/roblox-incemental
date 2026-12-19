# Tower Climb (Roblox Incremental Parkour)

Endloser Turm, neue Höhenrekorde geben Coins, Coins kaufen Upgrades
(Sprungkraft, Speed, Doppelsprung, Wall-Run), Rebirths geben dauerhafte
Multiplikatoren.

**Stand: Meilenstein 1 (Prototyp)**

- Ein Turmabschnitt: 40 Plattformen spiralförmig um eine Mittelsäule, Ziel auf dem Dach
- Rangliste (leaderstats) mit **Rekord** und **Coins**
- Anzeige oben in der Mitte: aktuelle Höhe, Rekord, Coins
- Neue Rekordhöhe gibt 1 Coin pro Stud, mit "+X Coins"-Popup
- Noch nicht drin: Speichern (DataStore), Upgrades, Rebirths, endloser Turm

## Projektstruktur

```
default.project.json   Rojo-Projekt: welcher Ordner wohin in Roblox gehört
rokit.toml             Welche Rojo-Version benutzt wird
src/
  shared/   -> ReplicatedStorage.Shared   (Server + Client)
    Config.luau          Alle Zahlen zum Herumspielen
    Height.luau          Höhe eines Characters berechnen
  server/   -> ServerScriptService.Server
    Main.server.luau     Startpunkt: Turm bauen, Höhen-System starten
    TowerBuilder.luau    Baut den Turm
    PlayerProgress.luau  Rekorde, Coins, leaderstats
  client/   -> StarterPlayer.StarterPlayerScripts.Client
    HeightDisplay.client.luau   Höhen-/Coin-Anzeige
```

Dateiendungen bei Rojo: `.server.luau` = Script, `.client.luau` = LocalScript,
`.luau` = ModuleScript.

## Einrichtung unter Windows (einmalig)

1. **Repo herunterladen.** Am einfachsten mit [GitHub Desktop](https://desktop.github.com/):
   File → Clone repository → `creixs/roblox-incemental`.
2. **Rokit installieren** (installiert Rojo in der richtigen Version):
   - Auf <https://github.com/rojo-rbx/rokit/releases> die Datei
     `rokit-…-windows-x86_64.zip` laden und entpacken.
   - Im entpackten Ordner PowerShell öffnen und `.\rokit.exe self-install` ausführen.
   - PowerShell schließen und neu öffnen.
3. **Rojo installieren.** PowerShell im Repo-Ordner öffnen
   (in GitHub Desktop: Repository → "Open in Command Prompt", oder im Explorer
   im Ordner Rechtsklick → "Im Terminal öffnen") und ausführen:
   ```
   rokit install
   rojo plugin install
   ```
   Fragt Rokit, ob du `rojo-rbx/rojo` vertraust, mit `y` bestätigen.
   Der zweite Befehl installiert das Rojo-Plugin in Roblox Studio.

## Jedes Mal zum Arbeiten

1. Im Repo-Ordner in PowerShell: `rojo serve` (Fenster offen lassen).
2. Roblox Studio öffnen → neues **Baseplate**-Template.
3. Oben Reiter **Plugins** → **Rojo** → **Connect**.
4. **Play** drücken und den Turm hochklettern.

Wenn sich der Code im Repo ändert (z. B. neuer PR gemergt): in GitHub Desktop
**Fetch/Pull**, Rojo synchronisiert automatisch nach Studio.

Tipp: Die Place in Studio speichern (z. B. `TowerClimb.rbxl`). `.rbxl`-Dateien
werden von Git ignoriert.

## Ideen für die nächsten Meilensteine

1. Speichern mit DataStore (Rekord, Coins)
2. Upgrade-Shop: Sprungkraft, Speed, Doppelsprung
3. Endloser Turm (Abschnitte werden beim Hochklettern nachgebaut)
4. Rebirth mit dauerhaftem Coin-Multiplikator
5. Wall-Run
