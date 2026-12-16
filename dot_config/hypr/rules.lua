-- Hyprland window, layer and workspace rules. Loaded by hyprland.lua.
-- Flattened from KooL dots v2.3.27.7 (system + user layers merged).

hl.window_rule({
  match = { class = "^([Ff]irefox|org.mozilla.firefox|[Ff]irefox-esr|[Ff]irefox-bin)$" },
  name = "tag-browser-firefox",
  tag = "+browser",
})
hl.window_rule({
  match = { class = "^([Gg]oogle-chrome(-beta|-dev|-unstable)?)$" },
  name = "tag-browser-google-chrome",
  tag = "+browser",
})
hl.window_rule({
  match = { class = "^(chrome-.+-Default)$" },
  name = "tag-browser-chrome-default-profile",
  tag = "+browser",
})
hl.window_rule({ match = { class = "^([Cc]hromium)$" }, name = "tag-browser-chromium", tag = "+browser" })
hl.window_rule({
  match = { class = "^([Mm]icrosoft-edge(-stable|-beta|-dev|-unstable))$" },
  name = "tag-browser-microsoft-edge",
  tag = "+browser",
})
hl.window_rule({
  match = { class = "^([Bb]rave-browser(-beta|-dev|-unstable)?)$" },
  name = "tag-browser-brave",
  tag = "+browser",
})
hl.window_rule({
  match = { class = "^([Tt]horium-browser|[Cc]achy-browser)$" },
  name = "tag-browser-thorium-cachy",
  tag = "+browser",
})
hl.window_rule({ match = { class = "^(zen-alpha|zen)$" }, name = "tag-browser-zen", tag = "+browser" })
hl.window_rule({
  match = { class = "^(swaync-control-center|swaync-notification-window|swaync-client|class)$" },
  name = "tag-notifications-swaync",
  tag = "+notif",
})
hl.window_rule({
  match = { title = "^(KooL Quick Cheat Sheet)$" },
  name = "tag-kool-cheat-sheet",
  tag = "+KooL_Cheat",
})
hl.window_rule({
  match = { title = "^(KooL Hyprland Settings)$" },
  name = "tag-kool-hyprland-settings",
  tag = "+KooL_Settings",
})
hl.window_rule({
  match = { class = "^(nwg-displays|nwg-look)$" },
  name = "tag-kool-settings-nwg-tools",
  tag = "+KooL-Settings",
})
hl.window_rule({
  match = { class = "^(ghostty|wezterm|Alacritty|kitty|kitty-dropterm)$" },
  name = "tag-terminal-emulators",
  tag = "+terminal",
})
hl.window_rule({
  match = { class = "^([Tt]hunderbird|org.mozilla.Thunderbird)$" },
  name = "tag-email-thunderbird",
  tag = "+email",
})
hl.window_rule({
  match = { class = "^(eu.betterbird.Betterbird)$" },
  name = "tag-email-betterbird",
  tag = "+email",
})
hl.window_rule({ match = { class = "^(org.gnome.Evolution)$" }, name = "tag-email-evolution", tag = "+email" })
hl.window_rule({
  match = { class = "^(codium|codium-url-handler|VSCodium)$" },
  name = "tag-projects-vscodium",
  tag = "+projects",
})
hl.window_rule({
  match = { class = "^(VSCode|code|code-url-handler)$" },
  name = "tag-projects-vscode",
  tag = "+projects",
})
hl.window_rule({ match = { class = "^(jetbrains-.+)$" }, name = "tag-projects-jetbrains", tag = "+projects" })
hl.window_rule({ match = { class = "^(dev.zed.Zed|antigravity)$" }, name = "tag-projects-zed", tag = "+projects" })
hl.window_rule({
  match = { class = "^(com.obsproject.Studio)$" },
  name = "tag-screenshare-obs",
  tag = "+screenshare",
})
hl.window_rule({
  match = { class = "^([Dd]iscord|[Ww]ebCord|[Vv]esktop)$" },
  name = "tag-im-discord-family",
  tag = "+im",
})
hl.window_rule({ match = { class = "^([Ff]erdium)$" }, name = "tag-im-ferdium", tag = "+im" })
hl.window_rule({
  match = { class = "^([Ww]hatsapp-for-linux|ZapZap|com.rtosta.zapzap)$" },
  name = "tag-im-whatsapp",
  tag = "+im",
})
hl.window_rule({
  match = { class = "^(org.telegram.desktop|io.github.tdesktop_x64.TDesktop)$" },
  name = "tag-im-telegram",
  tag = "+im",
})
hl.window_rule({ match = { class = "^(teams-for-linux)$" }, name = "tag-im-teams", tag = "+im" })
hl.window_rule({ match = { class = "^(im.riot.Riot|Element)$" }, name = "tag-im-element", tag = "+im" })
hl.window_rule({ match = { class = "^(gamescope)$" }, name = "tag-games-gamescope", tag = "+games" })
hl.window_rule({ match = { class = "^(steam_app_\\\\d+)$" }, name = "tag-games-steam-app", tag = "+games" })
hl.window_rule({ match = { xdg_tag = "^(proton-game)$" }, name = "tag-games-proton", tag = "+games" })
hl.window_rule({ match = { class = "^([Ss]team)$" }, name = "tag-gamestore-steam", tag = "+gamestore" })
hl.window_rule({ match = { title = "^([Ll]utris)$" }, name = "tag-gamestore-lutris", tag = "+gamestore" })
hl.window_rule({
  match = { class = "^(com.heroicgameslauncher.hgl)$" },
  name = "tag-gamestore-heroic",
  tag = "+gamestore",
})
hl.window_rule({
  match = { class = "^([Tt]hunar|org.gnome.Nautilus|[Pp]cmanfm-qt)$" },
  name = "tag-file-manager-common",
  tag = "+file-manager",
})
hl.window_rule({ match = { class = "^(app.drey.Warp)$" }, name = "tag-file-manager-warp", tag = "+file-manager" })
hl.window_rule({ match = { class = "^([Ww]aytrogen)$" }, name = "tag-wallpaper-waytrogen", tag = "+wallpaper" })
hl.window_rule({ match = { class = "^([Aa]udacious)$" }, name = "tag-multimedia-audacious", tag = "+multimedia" })
hl.window_rule({
  match = { class = "^([Mm]pv|vlc)$" },
  name = "tag-multimedia-video-players",
  tag = "+multimedia_video",
})
hl.window_rule({ match = { title = "^(ROG Control)$" }, name = "tag-settings-rog-control", tag = "+settings" })
hl.window_rule({ match = { class = "^(wihotspot(-gui)?)$" }, name = "tag-settings-wihotspot", tag = "+settings" })
hl.window_rule({
  match = { class = "^([Bb]aobab|org.gnome.[Bb]aobab)$" },
  name = "tag-settings-baobab",
  tag = "+settings",
})
hl.window_rule({
  match = { class = "^(gnome-disks|wihotspot(-gui)?)$" },
  name = "tag-settings-disks-and-hotspot",
  tag = "+settings",
})
hl.window_rule({ match = { title = "(Kvantum Manager)" }, name = "tag-settings-kvantum", tag = "+settings" })
hl.window_rule({
  match = { class = "^(file-roller|org.gnome.FileRoller)$" },
  name = "tag-settings-file-roller",
  tag = "+settings",
})
hl.window_rule({
  match = { class = "^(nm-applet|nm-connection-editor|blueman-manager)$" },
  name = "tag-settings-network-blueman",
  tag = "+settings",
})
hl.window_rule({
  match = { class = "^(pavucontrol|org.pulseaudio.pavucontrol|com.saivert.pwvucontrol)$" },
  name = "tag-settings-pavucontrol",
  tag = "+settings",
})
hl.window_rule({ match = { class = "^(qt5ct|qt6ct)$" }, name = "tag-settings-qtct", tag = "+settings" })
hl.window_rule({
  match = { class = "(xdg-desktop-portal-gtk)" },
  name = "tag-settings-xdg-portal-gtk",
  tag = "+settings",
})
hl.window_rule({
  match = { class = "^(org.kde.polkit-kde-authentication-agent-1)$" },
  name = "tag-settings-polkit-kde",
  tag = "+settings",
})
hl.window_rule({ match = { class = "^([Rr]ofi)$" }, name = "tag-settings-rofi", tag = "+settings" })
hl.window_rule({
  match = { class = "^(btrfs-assistant)$" },
  name = "tag-settings-btrfs-assistant",
  tag = "+settings",
})
hl.window_rule({ match = { class = "^(timeshift-gtk)$" }, name = "tag-settings-timeshift", tag = "+settings" })
hl.window_rule({
  match = { class = "^(gnome-system-monitor|org.gnome.SystemMonitor|io.missioncenter.MissionCenter)$" },
  name = "tag-viewer-system-monitor",
  tag = "+viewer",
})
hl.window_rule({ match = { class = "^(evince)$" }, name = "tag-viewer-evince", tag = "+viewer" })
hl.window_rule({
  match = { class = "^(eog|org.gnome.Loupe)$" },
  name = "tag-viewer-image-viewers",
  tag = "+viewer",
})
hl.window_rule({ match = { tag = "multimedia" }, name = "multimedia-disable-blur", no_blur = true })
hl.window_rule({ match = { tag = "multimedia" }, name = "multimedia-force-opacity", opacity = 1 })
hl.window_rule({
  float = true,
  match = { class = "([Zz]oom|onedriver|onedriver-launcher)" },
  name = "float-zoom-onedriver",
})
hl.window_rule({
  float = true,
  match = { class = "^(mpv|com.github.rafostar.Clapper)$" },
  name = "float-video-players",
})
hl.window_rule({ float = true, match = { class = "^([Qq]alculate-gtk)$" }, name = "float-qalculate" })
hl.window_rule({
  center = true,
  float = true,
  match = { title = "^(Authentication Required)$" },
  name = "float-center-auth-required-title",
})
hl.window_rule({
  center = true,
  float = true,
  match = {
    class = "^(xfce-polkit|mate-polkit|polkit-mate-authentication-agent-1)$",
    title = "^(Authentication required|Authentication Required)$",
  },
  name = "float-center-polkit-auth-dialog",
  size = "(monitor_w*0.35) (monitor_h*0.35)",
})
hl.window_rule({
  float = true,
  match = { class = "(codium|codium-url-handler|VSCodium)", title = "negative:(.*codium.*|.*VSCodium.*)" },
  name = "float-vscodium-secondary-window",
})
hl.window_rule({
  float = true,
  match = { class = "^(com.heroicgameslauncher.hgl)$", title = "negative:(Heroic Games Launcher)" },
  name = "float-heroic-secondary-window",
})
hl.window_rule({
  float = true,
  match = { class = "^([Ss]team)$", title = "negative:^([Ss]team)$" },
  name = "float-steam-secondary-window",
})
hl.window_rule({
  center = true,
  float = true,
  match = { title = "^(Add Folder to Workspace)$" },
  name = "float-center-add-folder-dialog",
  size = "(monitor_w*0.7) (monitor_h*0.6)",
})
hl.window_rule({
  center = true,
  float = true,
  match = { title = "^(Save As)$" },
  name = "float-center-save-as-dialog",
  size = "(monitor_w*0.7) (monitor_h*0.6)",
})
hl.window_rule({
  float = true,
  match = { initial_title = "(Open Files)" },
  name = "float-open-files-dialog",
  size = "(monitor_w*0.7) (monitor_h*0.6)",
})
hl.window_rule({
  center = true,
  float = true,
  match = { title = "^(SDDM Background)$" },
  name = "float-center-sddm-background",
  size = "(monitor_w*0.16) (monitor_h*0.12)",
})
hl.window_rule({
  center = true,
  float = true,
  match = { class = "^(yad)$" },
  name = "float-center-yad-dialog",
  size = "(monitor_w*0.2) (monitor_h*0.2)",
})
hl.window_rule({
  center = true,
  float = true,
  match = { class = "^(hyprland-donate-screen)$" },
  name = "float-center-hyprland-donate",
})
hl.window_rule({ center = true, match = { title = "^(ROG Control)$" }, name = "center-rog-control" })
hl.window_rule({ center = true, match = { title = "^(Keybindings)$" }, name = "center-keybindings" })
hl.window_rule({
  center = true,
  match = { class = "^(pavucontrol|org.pulseaudio.pavucontrol|com.saivert.pwvucontrol)$" },
  name = "center-pavucontrol",
})
hl.window_rule({
  center = true,
  match = { class = "^([Ww]hatsapp-for-linux|ZapZap|com.rtosta.zapzap)$" },
  name = "center-whatsapp",
})
hl.window_rule({ center = true, match = { class = "^(nm-connection-editor)$" }, name = "center-network-editor" })
hl.window_rule({
  center = true,
  match = { class = "^(nm-applet)$", title = "^(Wi-Fi Network Authentication Required)$" },
  name = "center-nm-auth-dialog",
})
hl.window_rule({
  idle_inhibit = "fullscreen",
  match = { fullscreen = true },
  name = "idle-inhibit-fullscreen-bool",
})
hl.window_rule({ idle_inhibit = "fullscreen", match = { fullscreen = 1 }, name = "idle-inhibit-fullscreen-int" })
hl.window_rule({ idle_inhibit = "fullscreen", match = { class = ".*" }, name = "idle-inhibit-any-class" })
hl.window_rule({ idle_inhibit = "fullscreen", match = { title = ".*" }, name = "idle-inhibit-any-title" })
hl.window_rule({ match = { tag = "browser" }, name = "opacity-browser-tag", opacity = "0.99 0.8" })
hl.window_rule({ match = { tag = "projects" }, name = "opacity-projects-tag", opacity = "0.9 0.8" })
hl.window_rule({ match = { tag = "im" }, name = "opacity-im-tag", opacity = "0.94 0.86" })
hl.window_rule({ match = { tag = "multimedia" }, name = "opacity-multimedia-tag", opacity = "0.94 0.86" })
hl.window_rule({ match = { tag = "file-manager" }, name = "opacity-file-manager-tag", opacity = "0.9 0.8" })
hl.window_rule({ match = { tag = "terminal" }, name = "opacity-terminal-tag", opacity = "0.9 0.7" })
hl.window_rule({
  match = { class = "^(gedit|org.gnome.TextEditor|mousepad)$" },
  name = "opacity-text-editors",
  opacity = "0.8 0.7",
})
hl.window_rule({ match = { class = "^(deluge)$" }, name = "opacity-deluge", opacity = "0.9 0.8" })
hl.window_rule({ match = { class = "^(seahorse)$" }, name = "opacity-seahorse", opacity = "0.9 0.8" })
hl.window_rule({
  match = { class = "^(jetbrains-.*)$" },
  name = "no-initial-focus-jetbrains",
  no_initial_focus = true,
})
hl.window_rule({ match = { title = "^(wind.*)$" }, name = "no-initial-focus-wind-title", no_initial_focus = true })
hl.window_rule({
  float = true,
  keep_aspect_ratio = true,
  match = { title = "^[Pp]icture-in-[Pp]icture$" },
  move = "72% 7%",
  name = "Picture-in-Picture",
  opacity = "0.95 0.75",
  pin = true,
  size = "(monitor_w*0.3) (monitor_h*0.3)",
})
hl.window_rule({
  center = true,
  float = true,
  match = {
    class = "^(org.cachyos.KernelManager)$",
    initial_class = "^(org.cachyos.KernelManager)$",
    initial_title = "^(CachyOS Kernel Manager)$",
    title = "^(CachyOS Kernel Manager)$",
  },
  name = "CachyOS Kernel Manager",
  size = "(monitor_w*0.6) (monitor_h*0.6)",
})
hl.window_rule({
  center = true,
  float = true,
  match = {
    class = "^(mainline-gtk)$",
    initial_class = "^(mainline-gtk)$",
    initial_title = "^(Mainline Kernels)$",
    title = "^(Mainline Kernels)$",
  },
  name = "Mainline Kernels",
  size = "(monitor_w*0.45) (monitor_h*0.55)",
})
hl.window_rule({
  center = true,
  float = true,
  match = {
    class = "^(org.kde.kwalletmanager)$",
    initial_class = "^(org.kde.kwalletmanager)$",
    initial_title = "^(Wallet Manager)$",
    title = "^(Wallet Manager)$",
  },
  name = "Kwallet",
  size = "(monitor_w*0.6) (monitor_h*0.6)",
})
hl.window_rule({
  center = true,
  float = true,
  match = {
    class = "^(nvidia-settings)$",
    initial_class = "^(nvidia-settings)$",
    initial_title = "^(NVIDIA Settings)$",
    title = "^(NVIDIA Settings)$",
  },
  name = "NVIDIA Settings",
  size = "(monitor_w*0.6) (monitor_h*0.6)",
})
hl.window_rule({
  center = true,
  float = true,
  match = {
    class = "^(org.cachyos.cachyos-pi)$",
    initial_class = "^(org.cachyos.cachyos-pi)$",
    initial_title = "^(CachyOS Package Installer)$",
    title = "^(CachyOS Package Installer)$",
  },
  name = "CachyOS Package Installer",
  size = "(monitor_w*0.6) (monitor_h*0.6)",
})
hl.window_rule({
  center = true,
  float = true,
  match = {
    class = "^(com.shellyorg.shelly)$",
    initial_class = "^(com.shellyorg.shelly)$",
    initial_title = "^(Shelly)$",
    title = "^(Shelly)$",
  },
  name = "Shelly",
  size = "(monitor_w*0.6) (monitor_h*0.6)",
})
hl.window_rule({
  center = true,
  float = true,
  match = {
    class = "^(CachyOSHello)$",
    initial_class = "^(CachyOSHello)$",
    initial_title = "^(CachyOS Hello)$",
    title = "^(CachyOS Hello)$",
  },
  name = "CachyOS Hello",
  size = "(monitor_w*0.6) (monitor_h*0.6)",
})
hl.window_rule({
  center = true,
  float = true,
  match = {
    class = "^(octopi-cachecleaner)$",
    initial_class = "^(octopi-cachecleaner)$",
    initial_title = "^(Cache Cleaner - Octopi)$",
    title = "^(Cache Cleaner - Octopi)$",
  },
  name = "Cache Cleaner - Octopi",
  size = "(monitor_w*0.6) (monitor_h*0.6)",
})
hl.window_rule({
  center = true,
  float = true,
  match = {
    class = "^(octopi)$",
    initial_class = "^(octopi)$",
    initial_title = "^(Octopi)$",
    title = "^(Octopi)$",
  },
  name = "Octopi Package Manager",
  size = "(monitor_w*0.6) (monitor_h*0.6)",
})
hl.window_rule({
  center = true,
  float = true,
  match = {
    class = "^(octopi-repoeditor)$",
    initial_class = "^(octopi-repoeditor)$",
    initial_title = "^(Repository Editor - Octop)$",
    title = "^(Repository Editor - Octopi)$",
  },
  name = "Repository Editor - Octopi",
  size = "(monitor_w*0.6) (monitor_h*0.6)",
})
hl.window_rule({
  center = true,
  float = true,
  match = { tag = "KooL_Cheat" },
  name = "KooL Cheat (tag)",
  size = "(monitor_w*0.65) (monitor_h*0.9)",
})
hl.window_rule({
  center = true,
  float = true,
  match = { tag = "wallpaper" },
  name = "Wallpaper (tag)",
  opacity = "0.9 0.7",
  size = "(monitor_w*0.7) (monitor_h*0.7)",
})
hl.window_rule({
  center = true,
  float = true,
  match = { tag = "settings" },
  name = "Settings (tag)",
  opacity = "0.8 0.7",
  size = "(monitor_w*0.7) (monitor_h*0.7)",
})
hl.window_rule({
  center = true,
  float = true,
  match = { tag = "viewer" },
  name = "Viewer (tag)",
  opacity = "0.82 0.75",
})
-- Image viewers keep the viewer float/center but stay fully opaque, focused or
-- not (override: ignore the global inactive_opacity too). After the tag rule
-- so it wins.
hl.window_rule({
  match = { class = "^(eog|org.gnome.Loupe)$" },
  name = "opacity-image-viewers",
  opacity = "1 override 1 override",
})
hl.window_rule({ center = true, float = true, match = { tag = "KooL-Settings" }, name = "KooL Settings (tag)" })
hl.window_rule({
  match = { tag = "multimedia_video" },
  name = "Multimedia Video (tag)",
  no_blur = true,
  opacity = 1,
})
hl.window_rule({ fullscreen = 0, match = { tag = "games" }, name = "Games (tag)", no_blur = true })
hl.window_rule({
  center = true,
  float = true,
  match = { class = "^([Ff]erdium)$" },
  name = "Ferdium",
  size = "(monitor_w*0.6) (monitor_h*0.7)",
})
hl.window_rule({
  center = true,
  float = true,
  match = { class = "(org.gnome.Calculator|qalculate-gtk)" },
  name = "Calculators",
  size = "(monitor_w*0.55) (monitor_h*0.45)",
})
hl.window_rule({
  center = true,
  float = true,
  match = { class = "([Tt]hunar)", title = "negative:(.*[Tt]hunar.*)" },
  name = "Thunar Dialogs",
})
hl.window_rule({
  center = true,
  float = true,
  match = {
    class = "^(Bitwarden)$",
    initial_class = "^(Bitwarden)$",
    initial_title = "^(Bitwarden)$",
    title = "^(Bitwarden)$",
  },
  name = "Bitwarden",
  size = "(monitor_w*0.6) (monitor_h*0.6)",
})
hl.window_rule({
  center = true,
  float = true,
  match = {
    class = "^(hyprpwcenter)$",
    initial_class = "^(hyprpwcenter)$",
    initial_title = "^(Pipewire Control Center)$",
    title = "^(Pipewire Control Center)$",
  },
  name = "hyprland audio panel",
  size = "(monitor_w*0.6) (monitor_h*0.6)",
})
hl.window_rule({
  center = true,
  float = true,
  match = {
    class = "^(garuda-assistant)$",
    initial_class = "^(garuda-assistant)$",
    initial_title = "^(Garuda Assistant)$",
    title = "^(Garuda Assistant)$",
  },
  name = "Garuda Assistant",
  size = "(monitor_w*0.6) (monitor_h*0.6)",
})
hl.window_rule({
  center = true,
  float = true,
  match = {
    class = "^(com.github.hyprmod)$",
    initial_class = "^(com.github.hyprmod)$",
    initial_title = "^(HyprMod)$",
    title = "^(HyprMod)$",
  },
  name = "HyprMod GUI",
  size = "(monitor_w*0.7) (monitor_h*0.75)",
})
hl.window_rule({
  center = true,
  float = true,
  match = {
    class = "^(com.github.wwmm.easyeffects)$",
    initial_class = "^(com.github.wwmm.easyeffects)$",
    initial_title = "^(Easy Effects)$",
    title = "^(Easy Effects)$",
  },
  name = "EasyEffects",
  size = "(monitor_w*0.6) (monitor_h*0.65)",
})
hl.window_rule({
  center = true,
  float = true,
  match = { class = "^(nz\\.co\\.mega\\.megasync)$", initial_class = "^(nz\\.co\\.mega\\.megasync)$" },
  name = "Megasync",
  size = "(monitor_w*0.1) (monitor_h*0.2)",
})
hl.window_rule({
  center = true,
  float = true,
  match = {
    class = "^(io.github.amit9838.mousam)$",
    initial_class = "^(io.github.amit9838.mousam)$",
    initial_title = "^(Mousam)$",
    title = "^(Mousam)$",
  },
  name = "Mousam Weather",
  size = "(monitor_w*0.7) (monitor_h*0.75)",
})
hl.window_rule({ float = true, match = { class = "kitty-dropterm" }, name = "dropterminal" })

hl.layer_rule({
  animation = "slide",
  blur = true,
  ignore_alpha = 0,
  match = { namespace = "rofi" },
  name = "system-layer-layerrule-001",
})
hl.layer_rule({
  animation = "slide",
  blur = true,
  ignore_alpha = 0,
  match = { namespace = "notifications" },
  name = "system-layer-layerrule-002",
})
hl.layer_rule({
  blur = true,
  ignore_alpha = 0.5,
  match = { namespace = "quickshell:overview" },
  name = "system-layer-layerrule-003",
})
hl.layer_rule({
  dim_around = true,
  match = { namespace = "quickshell:expose" },
  name = "system-layer-layerrule-004",
})
hl.layer_rule({
  blur = true,
  ignore_alpha = 0,
  match = { namespace = "quickshell:expose" },
  name = "system-layer-layerrule-005",
  xray = true,
})
hl.layer_rule({
  blur = true,
  ignore_alpha = 0,
  match = { namespace = "wallpaper" },
  name = "system-layer-layerrule-006",
})
hl.layer_rule({
  blur = true,
  ignore_alpha = 0,
  match = { namespace = "swaync-notification-window" },
  name = "system-layer-layerrule-007",
})
hl.layer_rule({
  blur = true,
  ignore_alpha = 0,
  match = { namespace = "com.aurora.keybinds_help" },
  name = "system-layer-layerrule-008",
})
hl.layer_rule({
  blur = true,
  ignore_alpha = 0,
  match = { namespace = "logout_dialog" },
  name = "system-layer-layerrule-009",
})

