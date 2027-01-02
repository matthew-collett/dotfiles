--!strict
local settings: OmniWMSettings = {
    appearance = {
        tabRailAppIcons = false,
    },
    appRules = {
        {
            assignToWorkspace = "1",
            assignToWorkspaceForAllWindows = true,
            bundleId = "com.mitchellh.ghostty",
            minHeight = 48,
            minWidth = 90,
        },
        {
            assignToWorkspace = "2",
            assignToWorkspaceForAllWindows = true,
            bundleId = "org.mozilla.firefox",
            minHeight = 120,
            minWidth = 500,
        },
        {
            assignToWorkspace = "3",
            assignToWorkspaceForAllWindows = true,
            bundleId = "md.obsidian",
        },
        {
            assignToWorkspace = "4",
            assignToWorkspaceForAllWindows = true,
            bundleId = "com.vscodium",
        },
        {
            assignToWorkspace = "5",
            assignToWorkspaceForAllWindows = true,
            bundleId = "com.tinyspeck.slackmacgap",
        },
        {
            assignToWorkspace = "5",
            assignToWorkspaceForAllWindows = true,
            bundleId = "com.apple.mail",
        },
        {
            assignToWorkspace = "5",
            assignToWorkspaceForAllWindows = true,
            bundleId = "com.edisonmail.edisonmail",
        },
        {
            bundleId = "com.apple.finder",
            layout = "float",
        },
        {
            bundleId = "com.bitwarden.desktop",
            layout = "float",
        },
        {
            bundleId = "com.1password.1password",
            layout = "float",
        },
        {
            bundleId = "com.anthropic.claudefordesktop",
            scratchpad = 1,
        },
        {
            bundleId = "com.spotify.client",
            minHeight = 600,
            minWidth = 800,
            scratchpad = 2,
        },
    },
    borders = {
        color = { -- #727272 ansi bright black
            alpha = 1,
            blue = 114 / 255,
            green = 114 / 255,
            red = 114 / 255,
        },
        enabled = false,
        width = 1,
    },
    commandPalette = {
        disabledModes = { "applications", "clipboard", "files" }, -- covered by raycast
    },
    focus = {
        crossesMonitorAtEdge = true, -- focus onto the next monitor at the edge
        edgeNavigationEnabled = false,
        followsMouse = true,
        followsWindowToMonitor = true, -- follow window to workspace after moving
        moveCrossesMonitorAtEdge = true, -- move windows onto the next monitor at the edge
        moveMouseToFocusedWindow = true,
    },
    gaps = {
        fullscreenUsesOuterGaps = true,
        outer = {
            bottom = 35,
            left = 35,
            right = 35,
            top = 35,
        },
    },
    general = {
        animationsEnabled = false,
        defaultLayoutType = "niri",
        hyperKeyModifiers = "Control+Option+Command", -- match raycast's hyper key
        ipcEnabled = true,
        tileSettingsWindow = true,
        updateChecksEnabled = false,
    },
    hotkeys = {
        { binding = "Hyper+T", id = "switchWorkspace.0" },
        { binding = "Hyper+F", id = "switchWorkspace.1" },
        { binding = "Hyper+N", id = "switchWorkspace.2" },
        { binding = "Hyper+V", id = "switchWorkspace.3" },
        { binding = "Hyper+M", id = "switchWorkspace.4" },
        { binding = "Hyper+Shift+T", id = "moveToWorkspace.0" },
        { binding = "Hyper+Shift+F", id = "moveToWorkspace.1" },
        { binding = "Hyper+Shift+N", id = "moveToWorkspace.2" },
        { binding = "Hyper+Shift+V", id = "moveToWorkspace.3" },
        { binding = "Hyper+Shift+M", id = "moveToWorkspace.4" },
        { binding = "Hyper+H", id = "focus.left" },
        { binding = "Hyper+J", id = "focus.down" },
        { binding = "Hyper+K", id = "focus.up" },
        { binding = "Hyper+L", id = "focus.right" },
        { binding = "Hyper+Shift+H", id = "move.left" },
        { binding = "Hyper+Shift+J", id = "move.down" },
        { binding = "Hyper+Shift+K", id = "move.up" },
        { binding = "Hyper+Shift+L", id = "move.right" },
        { binding = "Hyper+Period", id = "cycleSizeForward" },
        { binding = "Hyper+E", id = "expandContainerToAvailablePrimarySpan" },
        { binding = "Hyper+I", id = "consumeWindowIntoColumn" },
        { binding = "Hyper+O", id = "expelWindowFromColumn" },
        { binding = "Hyper+Y", id = "toggleColumnTabbed" },
        { binding = "Hyper+Left Bracket", id = "resizeContainerPrimarySpan.shrink" },
        { binding = "Hyper+Right Bracket", id = "resizeContainerPrimarySpan.grow" },
        { binding = "Hyper+Shift+Left Bracket", id = "resizeWindowSecondarySpan.shrink" },
        { binding = "Hyper+Shift+Right Bracket", id = "resizeWindowSecondarySpan.grow" },
        { binding = "Hyper+Equal", id = "balanceSizes" },
        { binding = "Hyper+Z", id = "toggleFullscreen" },
        { binding = "Hyper+C", id = "toggleScratchpad.1" },
        { binding = "Hyper+S", id = "toggleScratchpad.2" },
        { binding = "Hyper+G", id = "toggleFocusedWindowFloating" },
        { binding = "Hyper+Quote", id = "toggleFloatingFocus" },
        { binding = "Hyper+P", id = "openCommandPalette" },
        { binding = "Hyper+Slash", id = "toggleWorkspaceLayout" },
        { binding = "Hyper+W", id = "toggleOverview" },
        { binding = "Hyper+Comma", id = "openSettings" },
        { binding = "Hyper+U", id = "undo" },
        { binding = "Hyper+R", id = "redo" },
    },
    island = {
        enabled = false,
    },
    niri = {
        containerPrimarySpanPresets = { 1 / 3, 1 / 2, 1 }, -- cycle width through these
        defaultContainerPrimarySpan = 1, -- open new windows at full width
        edgeGaps = false,
        moveWindowStacksIntoColumn = false, -- swap a moved window with its neighbour instead of stacking
    },
    scratchpads = {
        autoHide = true,
        labels = {
            ["1"] = "Claude",
            ["2"] = "Spotify",
        },
    },
    statusBar = {
        enabled = false,
    },
    workspaces = {
        {
            displayName = "T",
            id = "19B4A9BF-9006-4A42-B101-B2EC07442F6B",
            layoutType = "default",
            monitorAssignment = {
                type = "main",
            },
            name = "1",
        },
        {
            displayName = "F",
            id = "7B2A555D-7FCD-4EFA-BDF0-5C804BBE95CD",
            layoutType = "default",
            monitorAssignment = {
                type = "main",
            },
            name = "2",
        },
        {
            displayName = "N",
            id = "59643DAF-F5CC-4EE7-A352-31E7CA21D4AD",
            layoutType = "default",
            monitorAssignment = {
                type = "main",
            },
            name = "3",
        },
        {
            displayName = "V",
            id = "0350AB7D-4DFF-4A48-A878-7E13D0E33DB2",
            layoutType = "default",
            monitorAssignment = {
                type = "main",
            },
            name = "4",
        },
        {
            displayName = "M",
            id = "58A465A8-C253-437D-8594-67E3697E6B5A",
            layoutType = "default",
            monitorAssignment = {
                type = "secondary",
            },
            name = "5",
        },
    },
    workspaceBar = {
        enabled = true,
    },
}

return settings
