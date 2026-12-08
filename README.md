# macOS Floating Reminders for KDE Plasma 6

[![KDE Plasma](https://img.shields.io/badge/KDE%20Plasma-6.0+-blue?style=flat-square&logo=kde&logoColor=white)](https://kde.org/plasma-desktop/)
[![Qt](https://img.shields.io/badge/Qt-6.8+-41CD52?style=flat-square&logo=qt&logoColor=white)](https://www.qt.io/)
[![Platform](https://img.shields.io/badge/Platform-Arch%20Linux%20%7C%20Linux-1793D1?style=flat-square&logo=archlinux&logoColor=white)](https://archlinux.org)
[![Version](https://img.shields.io/badge/Version-v2.0.1-orange?style=flat-square)](https://github.com/iam-sam17/macos-transparent-todo-plasmoid/releases/latest)
[![KDE Store](https://img.shields.io/badge/KDE%20Store-Available-1D99F3?style=flat-square&logo=kde&logoColor=white)](https://store.kde.org/p/2383754/)
[![License](https://img.shields.io/badge/License-MIT-yellow?style=flat-square)](./LICENSE)

A frameless, floating macOS-style Reminders & To-Do List widget built natively for **KDE Plasma 6 (Wayland and X11)**. Engineered with QtQuick, Kirigami, and Plasma 6 Applet APIs, delivering 100% transparent desktop integration with nested subtasks, customizable categories, native KDE configuration dialog (KCM), priority-based auto-sorting, and dual-layer local persistence.

<p align="center">
  <img src="assets/demo.gif" alt="macOS Floating Reminders Live Demo" width="420" />
</p>

<details>
  <summary>Static Previews (Dark &amp; Light Wallpapers)</summary>
  <br />
  <p align="center">
    <img src="assets/preview_dark.png" alt="macOS Floating Reminders on Dark Wallpaper" width="46%" />
    &nbsp;&nbsp;
    <img src="assets/preview_light.png" alt="macOS Floating Reminders on Light Wallpaper" width="46%" />
  </p>
</details>

---

## Key Features & Architecture

### 1. Zero-Container Frameless Canvas
* **Pure Desktop Float:** Employs `PlasmaCore.Types.NoBackground` to eliminate standard Plasma card borders, panel containers, and background masks. Text and controls float seamlessly across dynamic wallpapers.
* **Contrast-Optimized Typography:** Uses calibrated high-contrast drop shadows (`Text.DropShadow`, `rgba(0,0,0,0.85)`) to guarantee crystal-clear legibility across both bright, dark, and animated wallpaper themes.

### 2. Nested Subtasks System
* **Hierarchical Task Breakdown:** Expand tasks with subordinate action items (`subtasks`), each preserving its own independent completion state, 3-tier priority flag, and removal trigger.
* **Inline Subtask Management:** Create and toggle subtasks directly from the parent task row without opening secondary popup windows.

### 3. Multi-Tier Category Filtering
* **Instant Category Navigation:** Organize workflows with pre-configured pills (`All`, `Personal`, `Work`, `Urgent`).
* **On-the-Fly Creation:** Create custom categories instantly using the inline `+` button, fully integrated with the dual-layer filter engine (`All`, `Active`, `Done`).

### 4. Native KDE Configuration Panel (KCM)
Right-click the widget and select **Configure macOS Floating Reminders...** to access deep customization:
* **Font Family Selector:** Real-time font picker listing all system fonts (`Qt.fontFamilies()`).
* **Typography Controls:** Adjustable font size (11px – 32px), per-task Bold (`B`) & Italic (`I`) toggles.
* **Palette Customization:** Custom color pickers for task text, date header accents, and shadow effects.
* **Auto-Sort Engine:** Automatically hoist higher-priority items to the top of active views.

### 5. Dual-Layer Persistence Architecture
* **Primary Engine (Plasma KConfig):** Synchronizes configuration and model states with KDE Plasma's native configuration framework (`contents/config/main.xml`).
* **Secondary Engine (SQLite):** Client-side fallback using `QtQuick.LocalStorage` (`MacOSFloatingRemindersDB`), providing resilient local transaction handling and schema retention.

---

## Interface Layout

```text
 ┌──────────────────────────────────────────────────────────┐
 │  Reminders                             (+) [3 remaining] │
 │  ──────────────────────────────────────────────────────  │
 │  [   All (3)   ]    [  Active (3)  ]    [   Done (0)   ] │
 │  ──────────────────────────────────────────────────────  │
 │  (All)  (Personal)  (Work)  (Urgent)  (+)       (B)  (I) │
 │                                                          │
 │  ○ [!!!] Writing                   [Personal] [B][I][+][✕]│
 │  ○ [!]   Speaking                  [Personal]            │
 │  ○ [!!]  Listening                 [Personal]            │
 │                                                          │
 │  ┌────────────────────────────────────────────────────┐  │
 │  │  •  + Add a new reminder...                    [↑] │  │
 │  └────────────────────────────────────────────────────┘  │
 └──────────────────────────────────────────────────────────┘
```

---

## Installation & Deployment

### Method 1: KDE Store (Recommended — 1-Click)

Install directly from your KDE Plasma 6 desktop without using the terminal:

1. Right-click on your desktop → **Add or Manage Widgets...**
2. Click **Get New...** → **Download New Plasma Widgets**
3. Search for **`macOS Floating Reminders`** and click **Install**

Or visit the [KDE Store Page](https://store.kde.org/p/2383754/) directly.

### Method 2: Pre-Built `.plasmoid` Package

Download the latest `.plasmoid` bundle from [GitHub Releases](https://github.com/iam-sam17/macos-transparent-todo-plasmoid/releases/latest), then install or upgrade it with `kpackagetool6`:

```bash
# Clean install
kpackagetool6 --type Plasma/Applet --install macos-floating-reminders-v2.0.1.plasmoid

# Upgrade existing install
kpackagetool6 --type Plasma/Applet --upgrade macos-floating-reminders-v2.0.1.plasmoid
```

### Method 3: Automated Script

Clone the repository and run the automated installer:

```bash
git clone https://github.com/iam-sam17/macos-transparent-todo-plasmoid.git
cd macos-transparent-todo-plasmoid
chmod +x install.sh
./install.sh
```

> **Developer Mode:** To symlink the live repository into Plasma for instant live development, run:
> ```bash
> ./install.sh --dev
> ```

### Method 4: Install from Source (`kpackagetool6`)

Install or upgrade the package directly from the cloned repository using KDE's native tool:

```bash
# Clean install
kpackagetool6 --type Plasma/Applet --install .

# Upgrade existing install
kpackagetool6 --type Plasma/Applet --upgrade .
```

### Method 5: Manual Deployment / Symlink

```bash
mkdir -p ~/.local/share/plasma/plasmoids/
rm -rf ~/.local/share/plasma/plasmoids/org.minhaz.macos.transparent.todo
ln -sfn "$(pwd)" ~/.local/share/plasma/plasmoids/org.minhaz.macos.transparent.todo
```

To refresh Plasma Shell without restarting your desktop session:
```bash
qdbus6 org.kde.plasmashell /PlasmaShell org.kde.PlasmaShell.refreshCurrentShell
# Or restart service:
systemctl --user restart plasma-plasmashell.service
```

---

## Uninstallation

Remove the widget cleanly using `kpackagetool6`:

```bash
kpackagetool6 --type Plasma/Applet --remove org.minhaz.macos.transparent.todo
qdbus6 org.kde.plasmashell /PlasmaShell org.kde.PlasmaShell.refreshCurrentShell
```

---

## Interactions & Shortcuts

| Action | Trigger | Description |
| :--- | :--- | :--- |
| **Complete Task** | Checkbox Click | Toggles task between active and done states |
| **Add Subtask** | `+` on Task Row | Expands nested subtask input field |
| **Cycle Priority** | Priority Pill Click | Cycles priority (`None` → `Low !` → `Med !!` → `High !!!`) |
| **Quick Add** | `Enter` / Click `↑` | Submits task buffer into active category |
| **Category Filter** | Category Pill Click | Filters task view to selected category |
| **New Category** | Category `+` Click | Creates and persists a custom category |
| **Toggle Font Style**| Click `B` / `I` | Toggles Bold or Italic typography styling |
| **Delete Task** | Click `✕` Button | Purges task & subtasks from disk storage |
| **Configure Settings**| Right-Click → Configure | Opens native Plasma KCM appearance dialog |

---

## Repository Structure

```text
macos-transparent-todo-plasmoid/
├── assets/
│   ├── demo.gif            # Live interaction & transparency demo
│   ├── preview_dark.png    # Dark wallpaper floating preview
│   └── preview_light.png   # Light wallpaper dynamic contrast preview
├── contents/
│   ├── config/
│   │   ├── config.qml      # Plasma KCM settings category model
│   │   └── main.xml        # KConfig schema definition (14 properties)
│   └── ui/
│       ├── configGeneral.qml # Native Plasma appearance configuration GUI
│       └── main.qml        # Core Plasma 6 widget with subtasks & categories
├── install.sh              # Smart deployment script with dev-symlink & cache refresh
├── package.sh              # Clean .plasmoid bundle & SHA256 generator
├── metadata.json           # Plasma 6 applet descriptor & KPlugin metadata
├── LICENSE                 # MIT License
└── README.md               # Technical documentation
```

---

## Changelog

### v2.0.1 (2026-12-08)
* **Lightweight `.plasmoid` Packaging:** Added `package.sh` to build clean, minimal `.plasmoid` bundles (excluding preview image bloat) with SHA-256 checksums.
* **Metadata Cleanup:** Removed placeholder local email from `metadata.json` (`KPlugin.Authors[].Email` is optional in Plasma 6).
* **Community & Docs:** Added KDE Plasma 6 bug/feature GitHub issue templates, pre-built `.plasmoid` installation steps, and an `Uninstallation` guide.

### v2.0.0 (2026-10-17)
* **Nested Subtasks Engine:** Added multi-tier subtask hierarchy with individual completion toggles and priority indicators.
* **Dynamic Category System:** Implemented category pills (`Personal`, `Work`, `Urgent`, custom) with real-time filtering.
* **Native Plasma Settings (KCM):** Created `configGeneral.qml` with font family selector, custom font sizes, text color pickers, and accent colors.
* **Priority Sorting Engine:** Added automatic priority hoisting to sort urgent reminders to the top.
* **Installer Upgrade:** Redesigned `install.sh` with automated conflict cleanup and `--dev` symlink support.
* **Asset Refresh:** Updated visual preview assets showcasing empty state and active multi-tier tasks.

### v1.0.2
* **Qt 6 Enumeration Fix:** Resolved property assignment warnings by binding `Plasmoid.backgroundHints: PlasmaCore.Types.NoBackground`.
* **Empty-State Retention:** Fixed first-run sample tasks repopulating after clearing tasks.

---

## License

This project is licensed under the [MIT License](./LICENSE).

Author: **[Minhaz](https://github.com/iam-sam17)**
