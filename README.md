# Menu 11 Enhanced

A modern, grid-based application launcher for KDE Plasma 6, designed to feel right at home in the panel while staying out of your way.

<a id="screenshots"></a>
<table>
  <tr>
    <td align="center" width="50%">
      <img src="https://i.imgur.com/GcLDOHr.png" width="420" height="440" alt="Menu 11 Enhanced: pinned apps and recent documents">
    </td>
    <td align="center" width="50%">
      <img src="https://i.imgur.com/LNzHqqP.png" width="420" height="440" alt="Menu 11 Enhanced: all applications list">
    </td>
  </tr>
  <tr>
    <td align="center"><sub>Pinned apps &amp; recent documents</sub></td>
    <td align="center"><sub>All apps</sub></td>
  </tr>
</table>

## Features

### Launcher

- **Pinned apps grid** — keep your favorite applications one click away, with drag-and-drop reordering when using the manual order.
- **All apps list** — a clean, searchable list with optional descriptions.
- **Recent documents** — quickly reopen recently used files, with direct access to the file manager.
- **Instant search** — type anywhere in the menu to search applications and actions; results include KRunner-backed extras.
- **Full keyboard navigation** — arrow keys to move, Enter to launch, Escape to close or clear the search, and Tab to move between sections.
- **Context actions** — right-click applications to access actions, pin/unpin, and KDE favorite management.

### Layout & appearance

- Separate adjustable icon sizes for pinned apps, the all apps list, and recent documents (Small, Medium, Large, Huge).
- Configurable grid with 3–15 columns and 1–15 rows.
- Symmetric grid, list, search, and footer layout.
- Optional descriptions in the All apps list.
- Configurable menu position: panel default, centered, or centered above the bottom edge.
- Custom launcher icon or image.
- Optional user name and avatar in the footer.
- Individually toggleable footer buttons: Home, System Settings, Logout, Sleep / Suspend, Restart, and Shutdown.

### Views & ordering

- **Default view** — open the menu on either **Pinned** or **All apps**.
- **Show or hide sections** — toggle the Pinned section, All apps page, and Recent documents independently.
- **Pinned app order** — choose **Manual** (respects your KDE favorites order and lets you drag to reorder), **Name (A–Z)**, or **Name (Z–A)**. Automatic sorting disables drag reordering until you switch back to Manual.

## Compatibility

- KDE Plasma 6 (developed and tested on Plasma 6.8).
- Requires the KActivities statistics/favorites stack that ships with Plasma.

## Installation

### Option 1: Plasma GUI (recommended)

1. Download `menu.11.enhanced-1.1.4.plasmoid` from the [latest release](https://github.com/kurojs/Menu-11-Enhanced/releases/latest).
2. Right-click your panel or desktop and choose **Enter Edit Mode**.
3. Click **Add Widgets…** → **Get New Widgets** → **Install Widget From Local File…**.
4. Select the downloaded `.plasmoid` archive and install it.

### Option 2: Command line

```bash
kpackagetool6 --type=Plasma/Applet --install menu.11.enhanced-1.1.4.plasmoid
```

To upgrade an existing installation:

```bash
kpackagetool6 --type=Plasma/Applet --upgrade menu.11.enhanced-1.1.4.plasmoid
```

After installing or upgrading, restart the shell if the panel does not pick up the new version immediately:

```bash
systemctl --user restart plasma-plasmashell
```

### Option 3: From source

```bash
git clone https://github.com/kurojs/Menu-11-Enhanced.git
cd Menu-11-Enhanced
kpackagetool6 --type=Plasma/Applet --install .
```

## Configuration

Right-click the launcher and choose **Configure Menu 11 Enhanced** to open the settings:

| Setting | Description |
| --- | --- |
| **Icon** | Choose the launcher icon or a custom image. |
| **Pinned apps icon size** | Icon size for apps in the pinned grid. |
| **All apps icon size** | Icon size for apps in the All apps list. |
| **Default view** | Open the menu on Pinned or on All apps. |
| **Pinned app order** | Manual, Name (A–Z), or Name (Z–A). |
| **Show pinned section** | Enable or hide the pinned apps grid. |
| **Show all apps page** | Enable or hide the All apps page. |
| **Show recent documents** | Enable or hide the recent documents section. |
| **Show descriptions** | Show or hide application descriptions in the All apps list. |
| **Docs icon size** | Icon size for recent documents. |
| **Menu position** | Panel default, center, or center bottom. |
| **Number of columns / rows** | Grid size for the launcher pages. |
| **Account area** | Toggle the user name and avatar in the footer. |
| **Footer buttons** | Toggle Home, System Settings, Logout, Sleep / Suspend, Restart, and Shutdown. |

## Usage

- **Add to pinned:** drag an app from All apps onto the Pinned grid, or right-click it and choose **Add to Favorites**.
- **Remove from pinned:** right-click a pinned app and choose **Remove from Favorites**.
- **Reorder pinned apps:** with **Pinned app order** set to **Manual**, drag pinned apps to their new positions.
- **Search:** just start typing; clear the search with Escape.

## Credits

- Original launcher: [adhec/OnzeMenuKDE](https://github.com/adhec/OnzeMenuKDE)
- Upstream fork: [Eisteed/menu-11-next](https://github.com/Eisteed/menu-11-next)
- Enhanced version and maintenance: [kurojs](https://github.com/kurojs)

## License

GPL-2.0+
