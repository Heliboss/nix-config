hl.config {
  ecosystem = {
    no_update_news = true,
    enforce_permissions = true,
  },
}

-- Permissions
hl.permission { binary = '/nix/store/[a-z0-9]{32}-hyprlock-[0-9.]*/bin/hyprlock', type = 'screencopy', mode = 'allow' }
hl.permission { binary = '/nix/store/[a-z0-9]{32}-grim-[0-9.]*/bin/grim', type = 'screencopy', mode = 'allow' }
hl.permission { binary = '/nix/store/[a-z0-9]{32}-hyprpicker-[0-9.]*/bin/hyprpicker', type = 'screencopy', mode = 'allow' }
hl.permission { binary = '/nix/store/[a-z0-9]{32}-wl-screenrec-[0-9.]*/bin/wl-screenrec', type = 'screencopy', mode = 'allow' }
hl.permission {
  binary = '/nix/store/[a-z0-9]{32}-xdg-desktop-portal-hyprland-[0-9.]*/libexec/.xdg-desktop-portal-hyprland-wrapped',
  type = 'screencopy',
  mode = 'allow',
}

-- Cursor
hl.env('XCURSOR_THEME', 'Bocchi The Dino Cursor ver.1.0.0')
hl.env('XCURSOR_SIZE', '24')

hl.gesture {
  fingers = 3,
  direction = 'swipe',
  action = 'move',
}
hl.gesture {
  fingers = 4,
  direction = 'horizontal',
  action = 'workspace',
}
hl.gesture {
  fingers = 4,
  direction = 'pinch',
  action = 'float',
}

hl.config {
  gestures = {
    workspace_swipe_distance = 700,
    workspace_swipe_cancel_ratio = 0.2,
    workspace_swipe_min_speed_to_force = 5,
    workspace_swipe_direction_lock = true,
    workspace_swipe_direction_lock_threshold = 10,
    workspace_swipe_create_new = true,
  },

  general = {
    -- Gaps and border
    gaps_in = 4,
    gaps_out = 5,
    gaps_workspaces = 50,

    border_size = 2,
    col = {
      active_border = 'rgba(ea9a97FF)',
      inactive_border = 'rgba(313136FF)',
    },
    resize_on_border = true,

    no_focus_fallback = true,

    allow_tearing = true, -- This just allows the `immediate` window rule to work

    snap = {
      enabled = true,
      window_gap = 4,
      monitor_gap = 5,
      respect_gaps = true,
    },
  },

  decoration = {
    rounding = 12,

    blur = {
      enabled = false,
    },
    shadow = {
      enabled = false,
    },

    -- Dim
    dim_inactive = true,
    dim_strength = 0.15,
    dim_special = 0.1,
  },

  animations = {
    enabled = true,
  },
}
-- Curves
hl.curve('expressiveFastSpatial', { type = 'bezier', points = { { 0.42, 1.67 }, { 0.21, 0.90 } } })
hl.curve('expressiveSlowSpatial', { type = 'bezier', points = { { 0.39, 1.29 }, { 0.35, 0.98 } } })
hl.curve('expressiveDefaultSpatial', { type = 'bezier', points = { { 0.38, 1.21 }, { 0.22, 1.00 } } })
hl.curve('emphasizedDecel', { type = 'bezier', points = { { 0.05, 0.7 }, { 0.1, 1 } } })
hl.curve('emphasizedAccel', { type = 'bezier', points = { { 0.3, 0 }, { 0.8, 0.15 } } })
hl.curve('standardDecel', { type = 'bezier', points = { { 0, 0 }, { 0, 1 } } })
hl.curve('menu_decel', { type = 'bezier', points = { { 0.1, 1 }, { 0, 1 } } })
hl.curve('menu_accel', { type = 'bezier', points = { { 0.52, 0.03 }, { 0.72, 0.08 } } })
-- windows
hl.animation { leaf = 'windowsIn', enabled = true, speed = 3, bezier = 'emphasizedDecel', style = 'slide' }
hl.animation { leaf = 'windowsOut', enabled = true, speed = 2, bezier = 'emphasizedDecel', style = 'slide' }
hl.animation { leaf = 'windowsMove', enabled = true, speed = 3, bezier = 'emphasizedDecel', style = 'slide' }
hl.animation { leaf = 'border', enabled = true, speed = 10, bezier = 'emphasizedDecel' }
-- layers
hl.animation { leaf = 'layersIn', enabled = true, speed = 2.7, bezier = 'emphasizedDecel' }
hl.animation { leaf = 'layersOut', enabled = true, speed = 2.4, bezier = 'menu_accel' }
-- fade
hl.animation { leaf = 'fadeLayersIn', enabled = true, speed = 0.5, bezier = 'menu_decel' }
hl.animation { leaf = 'fadeLayersOut', enabled = true, speed = 2.7, bezier = 'menu_accel' }
-- workspaces
hl.animation { leaf = 'workspaces', enabled = true, speed = 7, bezier = 'menu_decel', style = 'slide' }
-- specialWorkspace
hl.animation {
  leaf = 'specialWorkspaceIn',
  enabled = true,
  speed = 2.8,
  bezier = 'emphasizedDecel',
  style = 'slidevert',
}
hl.animation {
  leaf = 'specialWorkspaceOut',
  enabled = true,
  speed = 1.2,
  bezier = 'emphasizedAccel',
  style = 'slidevert',
}

hl.config {
  input = {
    kb_layout = 'us',
    numlock_by_default = true,
    repeat_delay = 250,
    repeat_rate = 35,

    follow_mouse = 2,

    touchpad = {
      natural_scroll = true,
      disable_while_typing = true,
      clickfinger_behavior = true,
      scroll_factor = 0.5,
    },
  },

  misc = {
    disable_hyprland_logo = true,
    disable_splash_rendering = true,
    vrr = 1,
    mouse_move_enables_dpms = true,
    key_press_enables_dpms = true,
    animate_manual_resizes = false,
    animate_mouse_windowdragging = false,
    enable_swallow = true,
    swallow_regex = 'foot',
    allow_session_lock_restore = true,
    session_lock_xray = true,
    initial_workspace_tracking = false,
    focus_on_activate = false,
  },

  binds = {
    scroll_event_delay = 0,
    hide_special_on_workspace_change = true,
  },

  cursor = {
    zoom_factor = 1,
    zoom_rigid = false,
    hotspot_padding = 1,
  },
}

-- Layer rules
hl.layer_rule {
  name = 'rofi',
  match = {
    namespace = 'rofi',
  },
  animation = 'slide bottom',
  dim_around = true,
}

-- Window rules
hl.window_rule {
  name = 'center',
  match = {
    class = '.*',
    xwayland = false,
  },
  center = true,
}
hl.window_rule {
  name = 'foot',
  match = {
    class = 'foot',
  },
  size = { 960, 504 },
  opacity = '1 1 0.95',
}
-- special workspaces
hl.window_rule {
  name = 'terminal',
  match = {
    initial_title = 'foot-terminal',
  },
  workspace = 'special:terminal',
}
hl.window_rule {
  name = 'pavucontrol',
  match = {
    class = 'org.pulseaudio.pavucontrol',
  },
  workspace = 'special:gui',
}
hl.window_rule {
  name = 'easyeffects',
  match = {
    class = 'com.github.wwmm.easyeffects',
  },
  workspace = 'special:gui',
}
hl.window_rule {
  name = 'steam',
  match = {
    title = 'Steam',
  },
  workspace = 'special:steam',
}
hl.window_rule {
  name = 'prismlauncher',
  match = {
    class = 'org.prismlauncher.PrismLauncher',
  },
  workspace = 'special:steam',
}
hl.window_rule {
  name = 'discord',
  match = {
    class = 'vesktop',
  },
  workspace = 'special:discord',
}
-- applications
hl.window_rule {
  name = 'picture-in-picture',
  match = {
    title = 'Picture-in-Picture',
  },
  float = true,
  pin = true,
  size = { 640, 360 },
  move = { 'window_w*0.08', 'window_h*1.95' },
}
hl.window_rule {
  name = 'minecraft',
  match = {
    title = 'Minecraft.*|Raspberry Flavoured.*',
  },
  rounding = 0,
}
hl.window_rule {
  name = 'warframe',
  match = {
    title = 'Warframe',
  },
  fullscreen = true,
}
hl.window_rule {
  name = 'reaper',
  match = {
    class = 'REAPER',
  },
  center = true,
}
hl.window_rule {
  name = 'menu',
  match = {
    title = 'menu',
  },
  center = false,
}
hl.window_rule {
  name = 'kdenlive',
  match = {
    class = 'org.kde.kdenlive',
    float = true,
  },
  size = { 982, 562 },
}
hl.window_rule {
  name = 'kdialog',
  match = {
    class = 'org.kde.kdialog',
  },
  float = true,
  size = { 982, 562 },
}
hl.window_rule {
  name = 'tkinter',
  match = {
    class = 'Tk',
  },
  float = true,
  center = true,
  rounding = 0,
}
hl.window_rule {
  name = 'lovr',
  match = {
    class = 'LÖVR',
  },
  fullscreen = true,
  center = true,
  rounding = 0,
}
-- waybar stuff
hl.window_rule {
  name = 'gsimplecal',
  match = {
    title = 'gsimplecal',
  },
  move = { '35', '55' },
  animation = 'slide left',
}
hl.window_rule {
  name = 'note-waybar',
  match = {
    title = 'note-waybar',
  },
  float = true,
  pin = true,
  move = { '35', '100' },
  animation = 'slide left',
}
hl.window_rule {
  name = 'btop-waybar',
  match = {
    title = 'btop-waybar',
  },
  float = true,
  pin = true,
  move = { '35', '115' },
  animation = 'slide left',
}
hl.window_rule {
  name = 'gdu-waybar',
  match = {
    title = 'gdu-waybar',
  },
  float = true,
  pin = true,
  move = { '35', '225' },
  animation = 'slide left',
}
