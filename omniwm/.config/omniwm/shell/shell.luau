return {
    profiles = {
        default = {
            center = {
                "omniwm",
                "workspaces",
                "control-center",
                "wifi",
                "battery-details",
                "clock",
            },
            drawer = {
                devices = {
                    edge = "right",
                    widgets = { "bluetooth" },
                },
            },
            leading = {},
            scheme = "neutral",
            theme = "wallpaper",
            trailing = {},
            widgets = {
                ["battery-details"] = {
                    percent = "inside",
                },
                clock = {
                    date = false,
                },
                workspaces = {
                    compact = true,
                    indicator = "dots",
                },
            },
            workspaceBar = {
                fullWidth = false,
                height = 28,
                hideInNativeFullscreen = true,
                hoverPreviewsEnabled = false,
                showAccentHighlights = false,
                systemStatsButton = false,
                transparentBackground = true,
                yOffset = -5,
            },
        },
    },
}
