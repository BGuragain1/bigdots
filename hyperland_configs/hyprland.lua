----------------
--- MONITORS ---
----------------

-- See https://wiki.hyprland.org/Configuring/Monitors/
-- monitor = {"HDMI-A-1,preferred,1920x0,1"},
-- monitor = {"eDP-2,preferred,0x0,1.3334"},
-- monitor = {"HDMI-A-1,preferred,1920x0,1"},

monitor = {
  -- Monitor on the left (Starting at 0x0)
  "HDMI-A-1, preferred, 0x0, 1",

  -- Laptop on the right (Shifted right by the monitor's width, 1920)
  "eDP-2, preferred, 1920x0, 1.3334",
}


-------------------
--- MY PROGRAMS ---
-------------------

-- See https://wiki.hyprland.org/Configuring/Keywords/

-- Set programs that you use
local terminal = "kitty"
local fileManager = "nemo"
local menu = "tofi-drun -c ~/.config/tofi/configA --drun-launch=true"
local notes = "obsidian"
local editor = "code"
local editor_alt = "subl"
local colorPicker = "hyprpicker"

-- --enable-features=UseOzonePlatform --ozone-platform=wayland use this flag to launch CEF/Electron apps in wayland


-----------------
--- AUTOSTART ---
-----------------

-- Autostart necessary processes (like notifications daemons, status bars, etc.)
-- Or execute your favorite apps at launch like this:
exec_once = {
  "hypridle",
  "hyprlock",
  "hyprpaper",
  "/usr/lib/polkit-kde-authentication-agent-1", -- Polkit to manage passwords
  "/usr/bin/dunst",
  "waybar",
  -- "quickshell",
  -- "swww-daemon",
  -- "swww img /home/bigyan1/.config/assets/backgrounds/tree.jpg",

  "wl-paste --type text --watch cliphist store", -- clipboard
  "wl-paste --type image --watch cliphist store",
  -- 'rm "$HOME/.cache/cliphist/db"', -- it'll delete history at every restart

  "dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP",
  -- terminal,
  "nm-applet &",
  -- "waybar & hyprpaper & firefox",
}

-----------------------------
--- ENVIRONMENT VARIABLES ---
-----------------------------

-- See https://wiki.hyprland.org/Configuring/Environment-variables/

env = {
  "XCURSOR_SIZE,24",
  "HYPRCURSOR_SIZE,24",

  -- Firefox
  -- "MOZ_ENABLE_WAYLAND,1",

  -- Nvidia
  "LIBVA_DRIVER_NAME,nvidia",
  "XDG_SESSION_TYPE,wayland",
  "GBM_BACKEND,nvidia-drm",
  "__GLX_VENDOR_LIBRARY_NAME,nvidia", -- remove if firefox crashes
  "NVD_BACKEND,direct",
  "ELECTRON_OZONE_PLATFORM_HINT,auto",

  -- QT
  "QT_QPA_PLATFORM,wayland",
  "QT_QPA_PLATFORMTHEME,qt5ct",
  "QT_WAYLAND_DISABLE_WINDOWDECORATION,1",
  "QT_AUTO_SCREEN_SCALE_FACTOR,1",
  "QT_STYLE_OVERRIDE,kvantum",

  -- Toolkit Backend Variables
  "GDK_BACKEND,wayland,x11,*",
  "SDL_VIDEODRIVER,wayland",
  "CLUTTER_BACKEND,wayland",

  -- XDG Specifications
  "XDG_CURRENT_DESKTOP,Hyprland",
  "XDG_SESSION_TYPE,wayland",
  "XDG_SESSION_DESKTOP,Hyprland",
}


---------------------
--- LOOK AND FEEL ---
---------------------

-- Refer to https://wiki.hyprland.org/Configuring/Variables/

-- https://wiki.hyprland.org/Configuring/Variables/#general
general = {
  gaps_in = 5,
  gaps_out = 14,

  border_size = 2,

  -- https://wiki.hyprland.org/Configuring/Variables/#variable-types for info about colors
  -- ["col.active_border"] = "rgb(8aadf4) rgb(24273A) rgb(24273A) rgb(8aadf4) 45deg",
  -- ["col.inactive_border"] = "rgb(24273A) rgb(24273A) rgb(24273A) rgb(27273A) 45deg",

  -- Set to true enable resizing windows by clicking and dragging on borders and gaps
  resize_on_border = true,

  -- Please see https://wiki.hyprland.org/Configuring/Tearing/ before you turn this on
  allow_tearing = false,

  layout = "dwindle",
}

-- https://wiki.hyprland.org/Configuring/Variables/#decoration
decoration = {
  rounding = 10,

  -- Change transparency of focused and unfocused windows
  active_opacity = 1.0,
  inactive_opacity = 1.0,

  -- https://wiki.hyprland.org/Configuring/Variables/#blur
  blur = {
    enabled = true,
    size = 3,
    passes = 3,
    new_optimizations = true,
    vibrancy = 0.1696,
    ignore_opacity = true,
  },
}

-- https://wiki.hyprland.org/Configuring/Variables/#animations
animations = {
  enabled = true,

  -- Default animations, see https://wiki.hyprland.org/Configuring/Animations/ for more

  -- bezier = { "myBezier, 0.05, 0.9, 0.1, 1.05" },

  -- animation = {
  --   "windows, 1, 7, myBezier",
  --   "windowsOut, 1, 7, default, popin 80%",
  --   "border, 1, 10, default",
  --   "borderangle, 1, 8, default",
  --   "fade, 1, 7, default",
  --   "workspaces, 1, 6, default",
  -- },

  bezier = {
    "wind, 0.05, 0.9, 0.1, 1.05",
    "winIn, 0.1, 1.1, 0.1, 1.1",
    "winOut, 0.3, -0.3, 0, 1",
    "liner, 1, 1, 1, 1",
  },
  animation = {
    "windows, 1, 6, wind, slide",
    "windowsIn, 1, 6, winIn, slide",
    "windowsOut, 1, 5, winOut, slide",
    "windowsMove, 1, 5, wind, slide",
    "border, 1, 1, liner",
    "borderangle, 1, 30, liner, loop",
    "fade, 1, 10, default",
    "workspaces, 1, 5, wind",
  },
}

-- See https://wiki.hyprland.org/Configuring/Dwindle-Layout/ for more
-- dwindle = {
--   pseudotile = true, -- Master switch for pseudotiling.
--   preserve_split = true, -- You probably want this
-- }

-- See https://wiki.hyprland.org/Configuring/Master-Layout/ for more
master = {}

-- https://wiki.hyprland.org/Configuring/Variables/#misc
misc = {
  force_default_wallpaper = 0, -- Set to 0 or 1 to disable the anime mascot wallpapers
  disable_hyprland_logo = true, -- If true disables the random hyprland logo / anime girl background. :(
  disable_splash_rendering = true,
  vrr = 0,
}

-------------
--- INPUT ---
-------------

-- https://wiki.hyprland.org/Configuring/Variables/#input
input = {
  kb_layout = "us",
  kb_variant = "",
  kb_model = "",
  kb_options = "",
  kb_rules = "",

  follow_mouse = 1,
  -- force_no_accel = 1,

  sensitivity = 0, -- -1.0 - 1.0, 0 means no modification.

  touchpad = {
    natural_scroll = true,
  },
}

-- https://wiki.hyprland.org/Configuring/Variables/#gestures
-- gestures = {
--   workspace_swipe = true,
--   workspace_swipe_fingers = 3,
-- }

-- Example per-device config
-- See https://wiki.hyprland.org/Configuring/Keywords/#per-device-input-configs for more
device = {
  {
    name = "epic-mouse-v1",
    sensitivity = -0.5,
  },
}

----------------####
--- KEYBINDINGS ---
----------------####

-- See https://wiki.hyprland.org/Configuring/Keywords/
local mainMod = "mod1" -- Sets "Alt" key as main modifier (mod1 = Alt, SUPER = Windows key)

-- Using the earlier defined program variables
local terminal = "kitty"
local notes = "obsidian"
local editor = "code"
local editor_alt = "subl"
local menu = "tofi-drun -c ~/.config/tofi/configA --drun-launch=true"
local colorPicker = "hyprpicker"

-- Standard binds
bind = {
  mainMod .. ", Return, exec, " .. terminal,
  mainMod .. ", Tab, exec, pypr expose",
  mainMod .. ", O, exec, " .. notes,
  mainMod .. ", C, exec, " .. editor,
  mainMod .. ", S, exec, " .. editor_alt,
  mainMod .. ", Q, killactive,",
  mainMod .. ", M, exit,",
  mainMod .. ", F, fullscreen",
  mainMod .. ", D, exec, " .. menu,
  -- mainMod .. ", P, pseudo,", -- dwindle
  -- mainMod .. ", J, togglesplit,", -- dwindle

  "SUPER, E, exec, jome -d | wl-copy", -- Emojipicker + clipboard copy

  -- Move focus with mainMod + HJKL
  mainMod .. ", h, movefocus, l",
  mainMod .. ", l, movefocus, r",
  mainMod .. ", k, movefocus, u",
  mainMod .. ", j, movefocus, d",

  -- Switch workspaces with mainMod + [0-9]
  mainMod .. ", 1, workspace, 1",
  mainMod .. ", 2, workspace, 2",
  mainMod .. ", 3, workspace, 3",
  mainMod .. ", 4, workspace, 4",
  mainMod .. ", 5, workspace, 5",
  mainMod .. ", 6, workspace, 6",
  mainMod .. ", 7, workspace, 7",
  mainMod .. ", 8, workspace, 8",
  mainMod .. ", 9, workspace, 9",
  mainMod .. ", 0, workspace, 10",

  -- Move active window to a workspace with mainMod + SHIFT + [0-9]
  mainMod .. " SHIFT, 1, movetoworkspace, 1",
  mainMod .. " SHIFT, 2, movetoworkspace, 2",
  mainMod .. " SHIFT, 3, movetoworkspace, 3",
  mainMod .. " SHIFT, 4, movetoworkspace, 4",
  mainMod .. " SHIFT, 5, movetoworkspace, 5",
  mainMod .. " SHIFT, 6, movetoworkspace, 6",
  mainMod .. " SHIFT, 7, movetoworkspace, 7",
  mainMod .. " SHIFT, 8, movetoworkspace, 8",
  mainMod .. " SHIFT, 9, movetoworkspace, 9",
  mainMod .. " SHIFT, 0, movetoworkspace, 10",

  -- Move focused window directly to external monitor or laptop screen
  mainMod .. " SHIFT, L, movewindow, mon:HDMI-A-1",
  mainMod .. " SHIFT, H, movewindow, mon:eDP-2",

  -- (Optional) Move focus between monitors instead of moving window
  -- "SUPER, H, focusmonitor, l",
  -- "SUPER, L, focusmonitor, r",
  -- mainMod .. ", S, togglespecialworkspace, magic",
  mainMod .. " SHIFT, S, movetoworkspace, special:magic",

  -- Scroll through existing workspaces with mainMod + scroll
  mainMod .. ", mouse_down, workspace, e+1",
  mainMod .. ", mouse_up, workspace, e-1",

  -- Clipboard
  "SUPER, V, exec, cliphist list | tofi -c ~/.config/tofi/configV | cliphist decode | wl-copy",

  -- Colour Picker
  mainMod .. ", P, exec, " .. colorPicker .. " | wl-copy",

  -- Screen locking
  "SUPER, L, exec, hyprlock",

  -- wlogout
  mainMod .. ", ESCAPE, exec, wlogout",

  -- waybar
  "Ctrl, Escape, exec, killall waybar || waybar", -- toggle waybar

  -- screenshot
  ', Print, exec, grim -g "$(slurp)" - | wl-copy && wl-paste > ~/Pictures/screenshots/Screenshot-$(date +%F_%T).png | dunstify "Screenshot of the region taken" -t 1000',
  'SHIFT, Print, exec, grim - | wl-copy && wl-paste > ~/Pictures/screenshots/Screenshot-$(date +%F_%T).png | dunstify "Screenshot of whole screen taken" -t 1000',

  -- Volume and Media Control
  ", XF86AudioRaiseVolume, exec, pamixer -i 5",
  ", XF86AudioLowerVolume, exec, pamixer -d 5",
  ", XF86AudioMicMute, exec, pamixer --default-source -m",
  ", XF86AudioMute, exec, pamixer -t",
  ", XF86AudioPlay, exec, playerctl play-pause",
  ", XF86AudioPause, exec, playerctl play-pause",
  ", XF86AudioNext, exec, playerctl next",
  ", XF86AudioPrev, exec, playerctl previous",

  -- Screen brightness
  ", XF86MonBrightnessUp, exec, brightnessctl s +5%",
  ", XF86MonBrightnessDown, exec, brightnessctl s 5%-",
}

-- Mouse binding table (bindm)
bindm = {
  mainMod .. ", mouse:272, movewindow",
  mainMod .. ", mouse:273, resizewindow",
  mainMod .. ", Z, movewindow",
  mainMod .. ", X, resizewindow",
}

-- Repeatable keybinds (binde)
binde = {
  mainMod .. " SHIFT, Right, resizeactive, 30 0",
  mainMod .. " SHIFT, Left, resizeactive, -30 0",
  mainMod .. " SHIFT, Up, resizeactive, 0 -30",
  mainMod .. " SHIFT, Down, resizeactive, 0 30",
}

----------------------------------
--- WINDOWS AND WORKSPACES ---
----------------------------------

-- Use hyprctl clients to look for window class
-- See https://wiki.hyprland.org/Configuring/Window-Rules/ for more
-- See https://wiki.hyprland.org/Configuring/Workspace-Rules/ for workspace rules

-- windowrule = {
--   "float, ^(kitty)$",
--   "float, class:^(jome)$",
-- }

-- windowrulev2 = {
--   "float, class:^(kitty)$, title:^(kitty)$",
-- }

-- ---------------- Opacity ----------------

-- ---------------- Opacity ----------------

windowrule = {
  "opacity 0.90 0.90, match:class ^(Thorium-browser)$",
  "opacity 0.80 0.80, match:class ^(Code)$",
  "opacity 0.80 0.80, match:class ^(Arduino IDE)$",
  "opacity 0.80 0.80, match:class ^(dev.warp.Warp)$",
  "opacity 0.80 0.80, match:class ^(obsidian)$",
  "opacity 0.80 0.80, match:class ^(code-url-handler)$",
  "opacity 0.80 0.80, match:class ^(code-insiders-url-handler)$",
  "opacity 0.80 0.80, match:class ^(kitty)$",
  "opacity 0.80 0.80, match:class ^(org.gnome.Nautilus)$",
  "opacity 0.80 0.80, match:class ^(org.kde.ark)$",
  "opacity 0.80 0.80, match:class ^(nwg-look)$",
  "opacity 0.80 0.80, match:class ^(qt5ct)$",
  "opacity 0.80 0.80, match:class ^(qt6ct)$",
  "opacity 0.80 0.80, match:class ^(kvantummanager)$",

  "opacity 0.80 0.70, match:class ^(pavucontrol)$",
  "opacity 0.80 0.70, match:class ^(blueman-manager)$",
  "opacity 0.80 0.70, match:class ^(nm-applet)$",
  "opacity 0.70 0.70, match:class ^(Spotify)$",
  "opacity 0.70 0.70, match:initial_title ^(Spotify Free)$",
  "opacity 0.80 0.70, match:class ^(nm-connection-editor)$",
  "opacity 0.80 0.70, match:class ^(org.kde.polkit-kde-authentication-agent-1)$",
  "opacity 0.80 0.70, match:class ^(polkit-gnome-authentication-agent-1)$",
  "opacity 0.80 0.70, match:class ^(org.freedesktop.impl.portal.desktop.gtk)$",
  "opacity 0.80 0.70, match:class ^(org.freedesktop.impl.portal.desktop.hyprland)$",

  -- ---------------- Floating ----------------

  "float : on, match:class = ^(kvantummanager)$",
  "float : on, match:class = ^(qt5ct)$",
  "float : on, match:class = ^(qt6ct)$",
  "float : on, match:class = ^(nwg-look)$",
  "float : on, match:class = ^(org.kde.ark)$",
  "float : on, match:class = ^(pavucontrol)$",
  "float : on, match:class = ^(blueman-manager)$",
  "float : on, match:class = ^(nm-applet)$",
  "float : on, match:class = ^(nm-connection-editor)$",
  "float : on, match:class = ^(mpv)$",
  "float : on, match:class = ^(vlc)$",

  -- ---------------- Scratchpad ----------------

  "float = on, match:title = ^(Scratchpad)$",
  "size (1200) (700), match:title = ^(Scratchpad)$",
  "center = on, match:title = ^(Scratchpad)$",
  "move (monitor_w-window_w) 0, match:title = ^(Scratchpad)$",
}

-- Layer Rules
layerrule = {
  "blur = on, match:namespace = waybar",
  -- "ignore_alpha = 0, match:namespace = tofi",
  -- "ignore_alpha = 0, match:namespace = dunst",
  "blur = on, match:namespace = dunst",
}
