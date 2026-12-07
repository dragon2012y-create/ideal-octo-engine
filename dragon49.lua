--============================================================
-- AETHRA | SPECTRAL CONTROL
-- Full Roblox UI recreation based on the supplied reference.
-- Place this file in a LocalScript under StarterPlayerScripts.
-- Visual/demo controls only: no game cheating or anti-detection.
--============================================================

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local previous = playerGui:FindFirstChild("AETHRA")
if previous then previous:Destroy() end

local C = {
    bg = Color3.fromRGB(8, 11, 22),
    panel = Color3.fromRGB(13, 18, 33),
    panel2 = Color3.fromRGB(17, 24, 42),
    card = Color3.fromRGB(18, 27, 46),
    row = Color3.fromRGB(14, 22, 39),
    border = Color3.fromRGB(43, 57, 83),
    cyan = Color3.fromRGB(89, 224, 255),
    cyan2 = Color3.fromRGB(45, 178, 220),
    purple = Color3.fromRGB(151, 105, 255),
    white = Color3.fromRGB(230, 239, 252),
    muted = Color3.fromRGB(126, 143, 170),
    green = Color3.fromRGB(87, 220, 190),
    off = Color3.fromRGB(66, 81, 107)
}

local function new(className, props, parent)
    local obj = Instance.new(className)
    for key, value in pairs(props or {}) do
        obj[key] = value
    end
    obj.Parent = parent
    return obj
end

local function corner(obj, radius)
    new("UICorner", {CornerRadius = UDim.new(0, radius or 9)}, obj)
end

local function stroke(obj, color, thickness, transparency)
    return new("UIStroke", {
        Color = color or C.border,
        Thickness = thickness or 1,
        Transparency = transparency or 0.25
    }, obj)
end

local function label(parent, text, size, position, dimensions, color, font, align)
    return new("TextLabel", {
        BackgroundTransparency = 1,
        Text = text,
        TextSize = size or 12,
        Position = position or UDim2.new(),
        Size = dimensions or UDim2.new(1, 0, 0, 22),
        Font = font or Enum.Font.Gotham,
        TextColor3 = color or C.white,
        TextXAlignment = align or Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center,
        TextTruncate = Enum.TextTruncate.AtEnd
    }, parent)
end

local function button(parent, text, size, position, bg, textColor)
    local b = new("TextButton", {
        Size = size,
        Position = position,
        BackgroundColor3 = bg or C.panel2,
        BorderSizePixel = 0,
        Text = text,
        TextColor3 = textColor or C.white,
        TextSize = 11,
        Font = Enum.Font.GothamMedium,
        AutoButtonColor = false
    }, parent)
    corner(b, 8)
    return b
end

local gui = new("ScreenGui", {
    Name = "AETHRA",
    ResetOnSpawn = false,
    IgnoreGuiInset = true,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling
}, playerGui)

local scale = new("UIScale", {Scale = 1}, gui)
local viewport = workspace.CurrentCamera
local function updateScale()
    local size = viewport.ViewportSize
    scale.Scale = math.clamp(math.min(size.X / 1200, size.Y / 820), 0.58, 1)
end
updateScale()
viewport:GetPropertyChangedSignal("ViewportSize"):Connect(updateScale)

-- Main shell
local main = new("Frame", {
    Name = "Main",
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.51),
    Size = UDim2.fromOffset(1120, 690),
    BackgroundColor3 = C.bg,
    BorderSizePixel = 0,
    ClipsDescendants = true
}, gui)
corner(main, 16)
stroke(main, C.purple, 1.4, 0.12)

local gradient = new("UIGradient", {
    Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(13, 19, 36)),
        ColorSequenceKeypoint.new(0.55, Color3.fromRGB(8, 12, 25)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(17, 12, 34))
    }),
    Rotation = 25
}, main)

-- Header
local header = new("Frame", {
    Size = UDim2.new(1, 0, 0, 72),
    BackgroundColor3 = C.panel,
    BorderSizePixel = 0
}, main)

local brandMark = label(header, "◆", 29, UDim2.fromOffset(19, 10), UDim2.fromOffset(40, 40), C.cyan, Enum.Font.GothamBold)
brandMark.TextColor3 = C.purple
label(header, "AETHRA", 25, UDim2.fromOffset(59, 8), UDim2.fromOffset(190, 31), C.white, Enum.Font.GothamBold)
label(header, "S P E C T R A L   C O N T R O L", 9, UDim2.fromOffset(61, 39), UDim2.fromOffset(240, 18), C.cyan, Enum.Font.GothamBold)

local saveButton = button(header, "▣  Save", UDim2.fromOffset(82, 32), UDim2.new(1, -340, 0, 20), C.card)
local saveStatus = label(header, "", 9, UDim2.new(1, -340, 0, 51), UDim2.fromOffset(100, 12), C.green)
saveButton.MouseButton1Click:Connect(function()
    saveStatus.Text = "Saved locally"
    task.delay(2, function()
        if saveStatus.Parent then saveStatus.Text = "" end
    end)
end)

local globalButton = button(header, "Global     ﹀", UDim2.fromOffset(112, 32), UDim2.new(1, -245, 0, 20), C.card)
local menuButton = button(header, "☰", UDim2.fromOffset(34, 32), UDim2.new(1, -83, 0, 20), C.card)
local searchButton = button(header, "⌕", UDim2.fromOffset(34, 32), UDim2.new(1, -42, 0, 20), C.card)

-- Main body columns
local sidebar = new("Frame", {
    Size = UDim2.new(0, 205, 1, -72),
    Position = UDim2.fromOffset(0, 72),
    BackgroundColor3 = C.panel,
    BorderSizePixel = 0
}, main)

local content = new("Frame", {
    Size = UDim2.new(1, -500, 1, -92),
    Position = UDim2.fromOffset(215, 82),
    BackgroundTransparency = 1
}, main)

local preview = new("Frame", {
    Size = UDim2.fromOffset(205, 535),
    Position = UDim2.new(1, -218, 0, 95),
    BackgroundColor3 = C.panel,
    BorderSizePixel = 0
}, main)
corner(preview, 13)
stroke(preview, C.purple, 1, 0.22)

-- Sidebar profile and sections
label(sidebar, "AETHRA", 12, UDim2.fromOffset(49, 15), UDim2.fromOffset(120, 20), C.white, Enum.Font.GothamBold)
label(sidebar, "SPECTRAL CONTROL", 7, UDim2.fromOffset(49, 34), UDim2.fromOffset(130, 14), C.cyan, Enum.Font.GothamBold)
label(sidebar, "◆", 20, UDim2.fromOffset(18, 17), UDim2.fromOffset(25, 27), C.purple, Enum.Font.GothamBold)

local navHolder = new("ScrollingFrame", {
    Size = UDim2.new(1, -14, 1, -110),
    Position = UDim2.fromOffset(7, 60),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    ScrollBarThickness = 3,
    ScrollBarImageColor3 = C.purple,
    CanvasSize = UDim2.fromOffset(0, 0),
    AutomaticCanvasSize = Enum.AutomaticSize.Y
}, sidebar)
new("UIListLayout", {Padding = UDim.new(0, 5), SortOrder = Enum.SortOrder.LayoutOrder}, navHolder)

local pageTitle = label(content, "Legit", 17, UDim2.fromOffset(5, 0), UDim2.new(1, -10, 0, 24), C.white, Enum.Font.GothamBold)
label(content, "ACTIVE MODULE", 7, UDim2.fromOffset(5, -13), UDim2.new(1, -10, 0, 12), C.muted, Enum.Font.GothamBold)
local underline = new("Frame", {
    Size = UDim2.new(1, -10, 0, 2),
    Position = UDim2.fromOffset(5, 36),
    BackgroundColor3 = C.cyan,
    BorderSizePixel = 0
}, content)

local pageArea = new("ScrollingFrame", {
    Size = UDim2.new(1, -10, 1, -55),
    Position = UDim2.fromOffset(5, 48),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    ScrollBarThickness = 3,
    ScrollBarImageColor3 = C.cyan,
    CanvasSize = UDim2.fromOffset(0, 0),
    AutomaticCanvasSize = Enum.AutomaticSize.Y
}, content)

-- UI building blocks
local function section(parent, title, height, position)
    local frame = new("Frame", {
        Size = UDim2.new(1, -4, 0, height),
        Position = position or UDim2.new(),
        BackgroundColor3 = C.card,
        BorderSizePixel = 0
    }, parent)
    corner(frame, 12)
    stroke(frame, C.border, 1, 0.45)
    new("Frame", {
        Size = UDim2.fromOffset(5, 5),
        Position = UDim2.fromOffset(13, 15),
        BackgroundColor3 = C.cyan,
        BorderSizePixel = 0
    }, frame)
    label(frame, title, 11, UDim2.fromOffset(26, 7), UDim2.new(1, -36, 0, 22), C.white, Enum.Font.GothamBold)
    return frame
end

local function toggle(parent, title, y, initial)
    local row = new("Frame", {
        Size = UDim2.new(1, -16, 0, 38),
        Position = UDim2.fromOffset(8, y),
        BackgroundColor3 = C.row,
        BorderSizePixel = 0
    }, parent)
    corner(row, 8)
    label(row, title, 9, UDim2.fromOffset(12, 0), UDim2.new(1, -72, 1, 0), C.white)
    local on = initial == true
    local switch = button(row, "", UDim2.fromOffset(31, 17), UDim2.new(1, -42, 0.5, -8), on and C.cyan or C.off)
    corner(switch, 20)
    local knob = new("Frame", {
        Size = UDim2.fromOffset(11, 11),
        Position = UDim2.new(0, on and 17 or 3, 0.5, -5),
        BackgroundColor3 = Color3.fromRGB(245, 250, 255),
        BorderSizePixel = 0
    }, switch)
    corner(knob, 20)
    switch.MouseButton1Click:Connect(function()
        on = not on
        TweenService:Create(switch, TweenInfo.new(0.16), {BackgroundColor3 = on and C.cyan or C.off}):Play()
        TweenService:Create(knob, TweenInfo.new(0.16), {Position = UDim2.new(0, on and 17 or 3, 0.5, -5)}):Play()
    end)
    return function() return on end
end

local function slider(parent, title, y, initial, suffix)
    local value = initial
    label(parent, title, 9, UDim2.fromOffset(14, y), UDim2.new(0.65, 0, 0, 19), C.white)
    local val = label(parent, tostring(value) .. (suffix or ""), 9, UDim2.new(1, -55, 0, y), UDim2.fromOffset(42, 19), C.cyan, Enum.Font.GothamMedium, Enum.TextXAlignment.Right)
    local bar = new("Frame", {
        Size = UDim2.new(1, -105, 0, 4),
        Position = UDim2.new(0, 180, 0, y + 8),
        BackgroundColor3 = C.off,
        BorderSizePixel = 0
    }, parent)
    corner(bar, 5)
    local fill = new("Frame", {Size = UDim2.new(value / 100, 0, 1, 0), BackgroundColor3 = C.cyan, BorderSizePixel = 0}, bar)
    corner(fill, 5)
    local hit = new("TextButton", {Size = UDim2.new(1, 0, 0, 20), Position = UDim2.new(0, 0, 0.5, -10), BackgroundTransparency = 1, Text = ""}, bar)
    hit.MouseButton1Down:Connect(function()
        local x = math.clamp((UserInputService:GetMouseLocation().X - bar.AbsolutePosition.X) / bar.AbsoluteSize.X, 0, 1)
        value = math.floor(x * 100 + 0.5)
        fill.Size = UDim2.new(x, 0, 1, 0)
        val.Text = tostring(value) .. (suffix or "")
    end)
end

local function dropdown(parent, title, y, choices, selected)
    local current = selected or 1
    local drop = button(parent, title .. "                         " .. choices[current] .. "   ﹀",
        UDim2.new(1, -16, 0, 34), UDim2.fromOffset(8, y), C.row)
    drop.TextXAlignment = Enum.TextXAlignment.Left
    drop.TextSize = 9
    drop.MouseButton1Click:Connect(function()
        current = current % #choices + 1
        drop.Text = title .. "                         " .. choices[current] .. "   ﹀"
    end)
end

local function clearPage()
    for _, child in ipairs(pageArea:GetChildren()) do
        if child:IsA("GuiObject") then child:Destroy() end
    end
end

local function buildLegit()
    clearPage()
    local left = section(pageArea, "Aim Assistance", 248, UDim2.fromOffset(0, 0))
    toggle(left, "Legit Assist", 39, true)
    dropdown(left, "Activation", 82, {"Hold", "Toggle", "Always"}, 1)
    slider(left, "Assist FOV", 128, 72, "")
    slider(left, "Smoothness", 174, 68, "%")
    dropdown(left, "Target Area", 210, {"Head", "Torso", "Nearest"}, 1)

    local behavior = section(pageArea, "Behavior", 248, UDim2.fromOffset(0, 260))
    toggle(behavior, "Visibility Check", 39, true)
    toggle(behavior, "Recoil Control", 83, true)
    slider(behavior, "Control Strength", 129, 80, "%")
    slider(behavior, "Reaction Delay", 175, 80, " ms")
    toggle(behavior, "Pause While Moving", 211, false)

    local weapon = section(pageArea, "Weapon Profile", 215, UDim2.fromOffset(0, 520))
    dropdown(weapon, "Weapon Profile", 39, {"Adaptive", "Default", "Custom"}, 1)
    toggle(weapon, "Auto Profile", 82, true)
    toggle(weapon, "Scoped Only", 126, false)
    toggle(weapon, "Show Assist Radius", 170, true)
end

local pageDefinitions = {
    ["Rage"] = {
        {"Combat Options", {{"Enable Module", "toggle", true}, {"Show Module Status", "toggle", true}, {"Mode", "drop", {"Practice", "Training", "Manual"}}}},
        {"Performance", {{"Intensity", "slider", 75}, {"Update Rate", "slider", 60}}}
    },
    ["Visuals"] = {
        {"Visual Settings", {{"Glow Effect", "toggle", true}, {"Show Indicators", "toggle", true}, {"Color Theme", "drop", {"Cyan", "Purple", "Blue"}}, {"Glow Strength", "slider", 70}}},
        {"Display", {{"Show Labels", "toggle", true}, {"Compact Overlay", "toggle", false}}}
    },
    ["Skinchanger"] = {
        {"Appearance", {{"Enable Preview", "toggle", true}, {"Apply Local Theme", "toggle", false}, {"Skin Preset", "drop", {"Default", "Spectral", "Midnight"}}}},
        {"Color Profile", {{"Accent Intensity", "slider", 80}}}
    },
    ["Misc"] = {
        {"General Options", {{"Notifications", "toggle", true}, {"Smooth Animations", "toggle", true}, {"Show FPS", "toggle", true}, {"Show Clock", "toggle", false}}}
    },
    ["Anti-Detect"] = {
        {"Safety Information", {{"Privacy Reminder", "toggle", true}, {"Show Status", "toggle", true}}},
    },
    ["Scripting"] = {
        {"Script Tools", {{"Enable Editor Preview", "toggle", false}, {"Syntax Highlighting", "toggle", true}, {"Editor Font Size", "slider", 60}}}
    },
    ["Settings"] = {
        {"Interface Settings", {{"Save UI State", "toggle", true}, {"Sound Effects", "toggle", false}, {"Open on Startup", "toggle", true}, {"UI Scale", "slider", 90}}}
    },
    ["Configs"] = {
        {"Configuration Manager", {{"Current Config", "drop", {"Global", "Default", "Custom"}}, {"Auto Save", "toggle", true}, {"Show Config Notifications", "toggle", true}}}
    }
}

local function buildGeneric(name)
    clearPage()
    local y = 0
    local data = pageDefinitions[name] or {}
    for _, group in ipairs(data) do
        local items = group[2]
        local height = 42 + #items * 43
        local box = section(pageArea, group[1], height, UDim2.fromOffset(0, y))
        local rowY = 39
        for _, item in ipairs(items) do
            if item[2] == "toggle" then
                toggle(box, item[1], rowY, item[3])
                rowY = rowY + 43
            elseif item[2] == "slider" then
                slider(box, item[1], rowY, item[3], "%")
                rowY = rowY + 43
            elseif item[2] == "drop" then
                dropdown(box, item[1], rowY, item[3])
                rowY = rowY + 43
            end
        end
        y = y + height + 12
    end
end

-- Sidebar navigation headings + buttons
local activeNav
local function navHeading(text)
    local holder = new("Frame", {Size = UDim2.new(1, 0, 0, 24), BackgroundTransparency = 1}, navHolder)
    label(holder, text, 8, UDim2.fromOffset(12, 4), UDim2.new(1, -12, 0, 16), C.muted, Enum.Font.GothamBold)
end

local function navItem(name, iconText)
    local b = button(navHolder, iconText .. "   " .. name, UDim2.new(1, -5, 0, 37), UDim2.new(), C.panel2, C.muted)
    b.TextXAlignment = Enum.TextXAlignment.Left
    b.TextSize = 10
    local indicator = new("Frame", {Size = UDim2.new(0, 3, 1, -10), Position = UDim2.fromOffset(0, 5), BackgroundColor3 = C.cyan, Visible = false}, b)
    corner(indicator, 4)
    b.MouseButton1Click:Connect(function()
        if activeNav then
            activeNav.BackgroundColor3 = C.panel2
            activeNav.TextColor3 = C.muted
            activeNav:FindFirstChild("ActiveMark").Visible = false
        end
        activeNav = b
        b.BackgroundColor3 = Color3.fromRGB(25, 49, 70)
        b.TextColor3 = C.cyan
        indicator.Name = "ActiveMark"
        indicator.Visible = true
        pageTitle.Text = name
        if name == "Legit" then
            buildLegit()
        else
            buildGeneric(name)
        end
    end)
    indicator.Name = "ActiveMark"
end

navHeading("Aimbot")
navItem("Rage", "◇")
navItem("Legit", "◉")
navHeading("Common")
navItem("Visuals", "◎")
navItem("Skinchanger", "♢")
navItem("Misc", "◌")
navHeading("Utility")
navItem("Anti-Detect", "⬡")
navItem("Scripting", "›_")
navHeading("Other")
navItem("Settings", "⚙")
navItem("Configs", "▱")

-- Sidebar profile footer
local profile = new("Frame", {
    Size = UDim2.new(1, -18, 0, 48),
    Position = UDim2.new(0, 9, 1, -57),
    BackgroundColor3 = C.panel2,
    BorderSizePixel = 0
}, sidebar)
corner(profile, 10)
label(profile, "◉", 22, UDim2.fromOffset(9, 7), UDim2.fromOffset(30, 30), C.green, Enum.Font.GothamBold)
label(profile, player.DisplayName, 10, UDim2.fromOffset(43, 7), UDim2.new(1, -50, 0, 17), C.white, Enum.Font.GothamBold)
label(profile, "Premium  |  60 days", 8, UDim2.fromOffset(43, 24), UDim2.new(1, -50, 0, 14), C.muted)
new("Frame", {Size = UDim2.fromOffset(7, 7), Position = UDim2.new(1, -16, 0.5, -3), BackgroundColor3 = C.cyan, BorderSizePixel = 0}, profile)

-- Live preview card
label(preview, "●  LIVE PREVIEW", 9, UDim2.fromOffset(13, 12), UDim2.new(1, -25, 0, 20), C.white, Enum.Font.GothamBold)
new("Frame", {Size = UDim2.new(1, -18, 0, 1), Position = UDim2.fromOffset(9, 39), BackgroundColor3 = C.border, BorderSizePixel = 0}, preview)
local previewBox = new("ViewportFrame", {
    Size = UDim2.new(1, -18, 1, -65),
    Position = UDim2.fromOffset(9, 49),
    BackgroundColor3 = Color3.fromRGB(8, 19, 34),
    BorderSizePixel = 0,
    Ambient = Color3.fromRGB(120, 190, 230),
    LightColor = Color3.fromRGB(180, 220, 255),
    LightDirection = Vector3.new(-1, -1, -1)
}, preview)
corner(previewBox, 9)

-- Use the local avatar as the live preview model, if available.
task.spawn(function()
    local character = player.Character or player.CharacterAdded:Wait()
    character:WaitForChild("Humanoid", 10)
    if not character or not previewBox.Parent then return end
    local clone = character:Clone()
    for _, item in ipairs(clone:GetDescendants()) do
        if item:IsA("Script") or item:IsA("LocalScript") then
            item:Destroy()
        elseif item:IsA("BasePart") then
            item.Anchored = true
            item.CanCollide = false
        end
    end
    clone.Parent = previewBox
    local camera = Instance.new("Camera")
    camera.Parent = previewBox
    previewBox.CurrentCamera = camera
    local root = clone:FindFirstChild("HumanoidRootPart")
    if root then
        camera.CFrame = CFrame.lookAt(root.Position + Vector3.new(0, 2, 7), root.Position + Vector3.new(0, 1.5, 0))
    end
end)

label(preview, "AETHRA SYSTEM", 8, UDim2.new(0, 13, 1, -23), UDim2.new(1, -25, 0, 14), C.muted, Enum.Font.GothamBold)

-- Header interactions
globalButton.MouseButton1Click:Connect(function()
    globalButton.Text = globalButton.Text == "Global     ﹀" and "Local       ﹀" or "Global     ﹀"
end)

menuButton.MouseButton1Click:Connect(function()
    sidebar.Visible = not sidebar.Visible
end)

local searchOpen = false
searchButton.MouseButton1Click:Connect(function()
    searchOpen = not searchOpen
    pageTitle.Text = searchOpen and "Search" or (activeNav and activeNav.Text:gsub("^[^ ]+%s+", "") or "Legit")
    if searchOpen then
        clearPage()
        local search = new("TextBox", {
            Size = UDim2.new(1, -20, 0, 38),
            Position = UDim2.fromOffset(5, 5),
            BackgroundColor3 = C.row,
            Text = "",
            PlaceholderText = "Search modules...",
            PlaceholderColor3 = C.muted,
            TextColor3 = C.white,
            TextSize = 11,
            Font = Enum.Font.Gotham,
            ClearTextOnFocus = false
        }, pageArea)
        corner(search, 8)
    else
        buildLegit()
    end
end)

-- Start on Legit
for _, child in ipairs(navHolder:GetChildren()) do
    if child:IsA("TextButton") and child.Text:find("Legit", 1, true) then
        child:FindFirstChild("ActiveMark").Visible = true
        child.BackgroundColor3 = Color3.fromRGB(25, 49, 70)
        child.TextColor3 = C.cyan
        activeNav = child
        break
    end
end
buildLegit()

-- Entrance animation
main.Size = UDim2.fromOffset(0, 690)
TweenService:Create(main, TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
    Size = UDim2.fromOffset(1120, 690)
}):Play()

print("[AETHRA] Spectral Control UI loaded.")
