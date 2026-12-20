return {
    profiles = {
        default = {
            center = {},
            leading = {
                "apple-menu",
                "app-menu",
                "omniwm",
                "workspaces",
                "scratchpads",
            },
            theme = "catppuccin",
            trailing = {
                "input-source",
                "media",
                "notifications",
                "bluetooth",
                "volume",
                "wifi",
                "battery-details",
                "control-center",
                "system-stats",
                "clock",
                "privacy",
            },
            widgets = {
                ["battery-details"] = {
                    percent = "beside",
                },
                clock = {
                    icon = false,
                },
                notifications = {
                    native = true,
                },
                scratchpads = {
                    shownWindows = 1.0,
                },
            },
            workspaceBar = {
                backgroundOpacity = 0.0,
                fullWidthNotchMode = "rightOfNotch",
                notificationBadges = "off",
                reserveLayoutSpace = true,
                showAccentHighlights = false,
                showItemBackgrounds = false,
                solidBlackBackground = false,
                transparentBackground = false,
            },
        },
    },
    weather = {
        refresh = 15.0,
        units = "celsius",
    },
}
