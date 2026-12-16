# HQ Weapons Unlocked (Police Station / Polizeirevier) – DE / EN

---

## 🇩🇪 Deutsch

Mit dieser Mod kannst du im **Polizeirevier (HQ / Lobby)** auch ohne aktiven Einsatz schießen, zielen und Flashbangs/Granaten werfen – im gesamten Revier, nicht nur in der Schießbahn.

> **Hinweis:** Da die HQ-Waffensperre in *Ready or Not* über Level-Volumes (`ForceLowReadyVolume`, `LobbyFiringRangeArea`) und C++-Character-Flags gesteuert wird, läuft diese Mod über **UE4SS**.

### Installation (Schritt für Schritt)

#### 1. UE4SS herunterladen (einmalig)
1. Öffne die offizielle GitHub-Release-Seite von UE4SS:
   https://github.com/UE4SS-RE/RE-UE4SS/releases
2. Lade dort die aktuelle **Release-ZIP für Windows** herunter (z. B. `UE4SS_v3.x.x.zip`).

#### 2. Spielordner öffnen & UE4SS entpacken
1. Öffne **Steam** → Rechtsklick auf **Ready or Not** → **Verwalten** → **Lokale Dateien durchsuchen**.
   *(Standardpfad meistens: `C:\Program Files (x86)\Steam\steamapps\common\Ready Or Not\`)*
2. Öffne dort den Ordner:
   `<Ready Or Not>\ReadyOrNot\Binaries\Win64\`
3. Entpacke den **Inhalt** der heruntergeladenen UE4SS-ZIP direkt in diesen `Win64`-Ordner (dort liegen dann u. a. `dwmapi.dll` und der Ordner `ue4ss\`).

#### 3. Mod (`HQWeaponsUnlocked`) installieren
1. Kopiere den Ordner **`HQWeaponsUnlocked`** aus diesem Archiv nach:
   `<Ready Or Not>\ReadyOrNot\Binaries\Win64\ue4ss\Mods\HQWeaponsUnlocked\`
   *(Falls du eine ältere UE4SS-Version nutzt, bei der `Mods\` direkt in `Win64\Mods\` liegt, kopiere ihn dorthin.)*
2. Prüfe die Ordnerstruktur:
   ```text
   <Ready Or Not>\ReadyOrNot\Binaries\Win64\ue4ss\Mods\HQWeaponsUnlocked\
   ├── enabled.txt
   └── Scripts\
       └── main.lua
   ```

#### 4. Starten & Steuerung
* Starte *Ready or Not* normal über Steam – die Mod ist im Polizeirevier **automatisch aktiv**.
* **F5** – HQ-Waffenentsperrung im Spiel an-/ausschalten
* **F4** – Status-Diagnose in `<Ready Or Not>\ReadyOrNot\Binaries\Win64\ue4ss\UE4SS.log` schreiben

#### Fehlerbehebung
* **Nichts passiert im HQ?** Prüfe in `UE4SS.log`, ob `[HQWeaponsUnlocked] Geladen` und `ReceiveTick-Hooks aktiv` erscheint. Falls gar keine `UE4SS.log` entsteht, fehlt UE4SS (`dwmapi.dll` + `ue4ss\`) im `Win64`-Ordner.
* **Multiplayer:** Gedacht für Solo oder eigene Host-Lobbys.

---

## 🇺🇸 / 🇬🇧 English

This mod removes the weapon and equipment lock inside the **Police Station (HQ / Lobby)**, allowing you to aim, shoot, and throw flashbangs/grenades anywhere in the station—not just inside the shooting range.

> **Note:** Because the HQ weapon lock in *Ready or Not* is enforced by level volumes (`ForceLowReadyVolume`, `LobbyFiringRangeArea`) and C++ character flags, this mod requires **UE4SS**.

### Step-by-Step Installation

#### 1. Download UE4SS (one-time setup)
1. Go to the official UE4SS GitHub Releases page:
   https://github.com/UE4SS-RE/RE-UE4SS/releases
2. Download the latest **Windows release ZIP** (e.g. `UE4SS_v3.x.x.zip`).

#### 2. Open your game folder & extract UE4SS
1. Open **Steam** → right-click **Ready or Not** → **Manage** → **Browse local files**.
   *(Default Steam path is usually: `C:\Program Files (x86)\Steam\steamapps\common\Ready Or Not\`)*
2. Navigate to:
   `<Ready Or Not>\ReadyOrNot\Binaries\Win64\`
3. Extract the **contents** of the UE4SS ZIP directly into that `Win64` folder (you should see `dwmapi.dll` and the `ue4ss\` subfolder).

#### 3. Install `HQWeaponsUnlocked`
1. Copy the **`HQWeaponsUnlocked`** folder from this archive into:
   `<Ready Or Not>\ReadyOrNot\Binaries\Win64\ue4ss\Mods\HQWeaponsUnlocked\`
   *(If you use an older UE4SS release where `Mods\` is directly inside `Win64\Mods\`, place it there instead.)*
2. Verify the folder layout:
   ```text
   <Ready Or Not>\ReadyOrNot\Binaries\Win64\ue4ss\Mods\HQWeaponsUnlocked\
   ├── enabled.txt
   └── Scripts\
       └── main.lua
   ```

#### 4. Launch & Controls
* Start *Ready or Not* via Steam – the mod activates **automatically** when you spawn in the Police Station.
* **F5** – Toggle HQ weapon unlock on/off
* **F4** – Write diagnostic status to `<Ready Or Not>\ReadyOrNot\Binaries\Win64\ue4ss\UE4SS.log`

#### Troubleshooting
* **Not working in HQ?** Check `UE4SS.log` for `[HQWeaponsUnlocked] Geladen` and `ReceiveTick-Hooks aktiv`. If `UE4SS.log` does not exist, UE4SS (`dwmapi.dll` + `ue4ss\`) is not extracted into the `Win64` folder yet.
* **Multiplayer:** Intended for solo play or host-owned lobbies.
