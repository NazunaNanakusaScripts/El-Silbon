-- OpenSource Script
-- By Nazuna Nanakusa

local Players = game:GetService("Players")
local player = Players.LocalPlayer
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local SoundService = game:GetService("SoundService")
local ContextActionService = game:GetService("ContextActionService")
local GuiService = game:GetService("GuiService")
local Workspace = game:GetService("Workspace")
local RunService = game:GetService("RunService")
local ContentProvider = game:GetService("ContentProvider")

local pg = player:WaitForChild("PlayerGui", 10)
if not pg then
    warn("[OpenSource Script] PlayerGui not found")
    return
end
print("[OpenSource Script] Script loaded")

local brand = "Nazuna Nanakusa"
local mint = Color3.fromRGB(149, 240, 201)
local ink = Color3.fromRGB(13, 35, 30)
local paper = Color3.fromRGB(237, 244, 243)
local rgb = Color3.fromRGB

local function make(className, parent, props)
    local obj = Instance.new(className)
    for key, value in pairs(props) do obj[key] = value end
    obj.Parent = parent
    return obj
end
local function corner(obj, radius)
    make("UICorner", obj, {CornerRadius = UDim.new(0, radius)})
end
local function animate(obj, duration, props)
    local tween = TweenService:Create(obj, TweenInfo.new(duration, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), props)
    tween:Play()
    return tween
end

local UI = { Width = 536, Height = 368, Header = 52, Scale = 1, IntroFadeSeconds = 0.38 }
local connections = {}
local function track(c) table.insert(connections, c) return c end
local alive = true
local onShutdown

local previous = pg:FindFirstChild("NazunaGUI")
if previous then previous:Destroy() end

local screen = make("ScreenGui", pg, {
    Name = "NazunaGUI", ResetOnSpawn = false, DisplayOrder = 100,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
})
local function shutdown()
    if not alive then return end
    alive = false
    for _, c in ipairs(connections) do c:Disconnect() end
    if onShutdown then onShutdown() end
end
track(screen.Destroying:Connect(shutdown))

local PLATFORM_NAME = "NazunaAntiVoidPlate"
local PLATFORM_Y = 147.54
local SAFE_Y = 167.29
local platform

local function removePlatform()
    if platform then platform:Destroy() end
    platform = nil
end

local function createPlatform()
    if platform and platform.Parent then return end
    platform = make("Part", Workspace, {
        Name = PLATFORM_NAME, Anchored = true, CanCollide = true,
        CanTouch = false, CanQuery = false, Size = Vector3.new(2048, 2, 2048),
        Position = Vector3.new(0, PLATFORM_Y, 0), Material = Enum.Material.SmoothPlastic,
        Color = mint, Transparency = 0.75,
    })
end
onShutdown = removePlatform
createPlatform()

local root = make("Frame", screen, {
    Name = "SafeArea", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1,
})
local function stroke(object, color, transparency)
    return make("UIStroke", object, {Color = color, Thickness = 1,
        Transparency = transparency or 0.6, ApplyStrokeMode = Enum.ApplyStrokeMode.Border})
end
local function label(parent, name, text, position, size, color, textSize)
    return make("TextLabel", parent, {
        Name = name, Text = text, Position = position, Size = size,
        BackgroundTransparency = 1, BorderSizePixel = 0,
        Font = Enum.Font.GothamMedium, TextSize = textSize or 13,
        TextColor3 = color or paper, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 4,
    })
end
local function fitText(object, maximum)
    object.TextScaled = true
    make("UITextSizeConstraint", object, {MinTextSize = 8, MaxTextSize = maximum})
end
local function safeScale(width, height)
    local size = root.AbsoluteSize
    return math.max(0.1, math.min(UI.Scale, 1, (size.X - 24) / width, (size.Y - 24) / height))
end

local intro = make("Frame", root, {
    Name = "Intro", AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(430, 330),
    BackgroundTransparency = 1, BorderSizePixel = 0,
})
local introScale = make("UIScale", intro, {Scale = safeScale(430, 330)})
track(root:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
    if intro.Parent then introScale.Scale = safeScale(430, 330) end
end))
local textPlate = make("Frame", intro, {
    Name = "TextContrast", Position = UDim2.fromOffset(28, 187),
    Size = UDim2.fromOffset(374, 140), BackgroundColor3 = Color3.fromRGB(8, 12, 18),
    BackgroundTransparency = 0.12, BorderSizePixel = 0, ZIndex = 2,
})
corner(textPlate, 16)
local introAccent = make("Frame", textPlate, {Name = "Accent", AnchorPoint = Vector2.new(0.5, 0),
    Position = UDim2.fromScale(0.5, 0), Size = UDim2.fromOffset(0, 2),
    BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0})
make("UIGradient", introAccent, {Color = ColorSequence.new(mint, Color3.fromRGB(165, 137, 231))})
animate(introAccent, 0.72, {Size = UDim2.fromOffset(186, 2)})
local title = label(intro, "Title", "Nazuna Script", UDim2.fromOffset(40, 204), UDim2.fromOffset(350, 40), paper, 30)
title.Font = Enum.Font.GothamBold
title.TextXAlignment = Enum.TextXAlignment.Center
title.TextColor3 = Color3.new(1, 1, 1)
title.ZIndex = 4
local introCaption = label(intro, "Mode", "By Nazuna Nanakusa", UDim2.fromOffset(40, 252),
    UDim2.fromOffset(350, 28), mint, 15)
introCaption.ZIndex = 4
introCaption.TextXAlignment = Enum.TextXAlignment.Center
local buildLabel = label(intro, "ONLY", "OpenSource Script", UDim2.fromOffset(40, 282),
    UDim2.fromOffset(350, 24), mint, 14)
buildLabel.Font = Enum.Font.GothamBold
buildLabel.TextXAlignment = Enum.TextXAlignment.Center

local function revealLine(line, delaySeconds, top)
    line.TextTransparency = 1
    line.Position = UDim2.fromOffset(40, top + 8)
    TweenService:Create(line,
        TweenInfo.new(0.42, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false, delaySeconds),
        {TextTransparency = 0, Position = UDim2.fromOffset(40, top)}):Play()
end
revealLine(title, 0.10, 197)
revealLine(introCaption, 0.22, 245)
revealLine(buildLabel, 0.34, 280)

task.wait(1.95)
if not alive or not screen.Parent then return end

local opacity = make("NumberValue", intro, {Name = "Fade", Value = 0})
for _, object in ipairs(intro:GetDescendants()) do
    if object:IsA("GuiObject") then
        object:SetAttribute("BaseBackgroundTransparency", object.BackgroundTransparency)
    end
    if object:IsA("TextLabel") then
        object:SetAttribute("BaseTextTransparency", 0)
        object:SetAttribute("BaseStrokeTransparency", object.TextStrokeTransparency)
    end
end
track(opacity.Changed:Connect(function(value)
    intro:SetAttribute("IntroFade", value)
    for _, object in ipairs(intro:GetDescendants()) do
        local function fading(attr, prop)
            local base = object:GetAttribute(attr)
            if base ~= nil then object[prop] = base + (1 - base) * value end
        end
        if object:IsA("GuiObject") then fading("BaseBackgroundTransparency", "BackgroundTransparency") end
        if object:IsA("TextLabel") then
            fading("BaseTextTransparency", "TextTransparency")
            fading("BaseStrokeTransparency", "TextStrokeTransparency")
        end
    end
end))
local fade = TweenService:Create(opacity, TweenInfo.new(UI.IntroFadeSeconds, Enum.EasingStyle.Linear), {Value = 1})
fade:Play()
fade.Completed:Wait()
intro:Destroy()
if not alive or not screen.Parent then return end

local function fitPanel()
    UI.Width = math.clamp(root.AbsoluteSize.X - 16, 240, 536)
    UI.Height = math.clamp(root.AbsoluteSize.Y - 20, 174, 368)
end
fitPanel()

local panel = make("Frame", root, {
    Name = "MainFrame", AnchorPoint = Vector2.new(1, 0),
    Position = UDim2.new(1, -12, 0, 48), Size = UDim2.fromOffset(UI.Width, UI.Height),
    BackgroundColor3 = Color3.fromRGB(17, 25, 32), BorderSizePixel = 0, ClipsDescendants = true,
})
corner(panel, 16)
stroke(panel, Color3.fromRGB(119, 169, 156), 0.58)
local panelScale = make("UIScale", panel, {Scale = safeScale(UI.Width, UI.Height)})

local bgImage = make("ImageLabel", panel, {
    Name = "Background", Size = UDim2.fromScale(1, 1),
    BackgroundTransparency = 1, Image = "rbxassetid://76750421257271",
    ImageTransparency = 0.15, ImageColor3 = Color3.new(1, 1, 1),
    ScaleType = Enum.ScaleType.Crop, ZIndex = 1,
})
task.spawn(function()
    pcall(function() ContentProvider:PreloadAsync({bgImage}) end)
    bgImage.ImageTransparency = 0.15
end)

local titleBar = make("Frame", panel, {
    Name = "TitleBar", Size = UDim2.new(1, -48, 0, UI.Header),
    BackgroundColor3 = Color3.fromRGB(12, 12, 18), BackgroundTransparency = 0.25,
    Active = true, ZIndex = 5,
})
local accentLine = make("Frame", titleBar, {Name = "Accent", BorderSizePixel = 0,
    BackgroundColor3 = paper, Position = UDim2.new(0, 12, 1, -2), Size = UDim2.new(1, -24, 0, 2)})
make("UIGradient", accentLine, {Color = ColorSequence.new(mint, Color3.fromRGB(156, 125, 225))})
local headerTitle = label(titleBar, "Brand", brand, UDim2.fromOffset(16, 10), UDim2.new(1, -62, 0, 20), paper, 14)
headerTitle.Font = Enum.Font.GothamBold
fitText(headerTitle, 14)
label(titleBar, "Subtitle", "OpenSource Script", UDim2.fromOffset(16, 30), UDim2.new(1, -62, 0, 14), Color3.fromRGB(151, 176, 176), 10)

local minimize = make("TextButton", panel, {
    Name = "Minimize", Position = UDim2.new(1, -48, 0, 4), Size = UDim2.fromOffset(44, 44),
    Text = "−", TextColor3 = paper, TextSize = 24, Font = Enum.Font.GothamMedium,
    BackgroundTransparency = 1, ZIndex = 6,
})
local body = make("Frame", panel, {
    Name = "Content", Position = UDim2.fromOffset(0, UI.Header),
    Size = UDim2.new(1, 0, 0, UI.Height - UI.Header), BackgroundTransparency = 1, ZIndex = 4,
})
make("Frame", body, {Size = UDim2.new(1, -36, 0, 1), Position = UDim2.fromOffset(18, 0),
    BackgroundColor3 = mint, BackgroundTransparency = 0.8, BorderSizePixel = 0})

local minimized = false
local sizeTween
local function clampPanel()
    local area = root.AbsoluteSize
    if area.X <= 0 or area.Y <= 0 then return end
    local size = panel.AbsoluteSize
    local p = panel.Position
    local x = area.X * p.X.Scale + p.X.Offset
    local y = area.Y * p.Y.Scale + p.Y.Offset
    panel.Position = UDim2.fromOffset(
        math.clamp(x, size.X, area.X),
        math.clamp(y, 0, math.max(0, area.Y - size.Y)))
end
minimize.Activated:Connect(function()
    minimized = not minimized
    minimize.Text = minimized and "+" or "−"
    body.Visible = not minimized
    if sizeTween then sizeTween:Cancel() end
    sizeTween = animate(panel, 0.22, {Size = UDim2.fromOffset(UI.Width, minimized and UI.Header or UI.Height)})
    sizeTween.Completed:Connect(clampPanel)
end)

local dragInput, dragStart, origin
local function stopDrag() dragInput = nil end
titleBar.InputBegan:Connect(function(input)
    if dragInput then return end
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        clampPanel()
        dragInput, dragStart, origin = input, input.Position, panel.Position
    end
end)
track(UserInputService.InputChanged:Connect(function(input)
    if not dragInput then return end
    local mouse = dragInput.UserInputType == Enum.UserInputType.MouseButton1
    if input == dragInput or (mouse and input.UserInputType == Enum.UserInputType.MouseMovement) then
        local delta = input.Position - dragStart
        panel.Position = origin + UDim2.fromOffset(delta.X, delta.Y)
        clampPanel()
    end
end))
track(UserInputService.InputEnded:Connect(function(input)
    if input == dragInput then stopDrag() end
end))
track(UserInputService.WindowFocusReleased:Connect(stopDrag))
track(root:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
    stopDrag() fitPanel()
    if sizeTween then sizeTween:Cancel() end
    panel.Size = UDim2.fromOffset(UI.Width, minimized and UI.Header or UI.Height)
    body.Size = UDim2.new(1, 0, 0, UI.Height - UI.Header)
    panelScale.Scale = safeScale(UI.Width, UI.Height)
    task.defer(function() if panel.Parent then clampPanel() end end)
end))
clampPanel()

local function textButton(parent, name, caption)
    local button = make("TextButton", parent, {Name = name, Text = caption,
        TextColor3 = paper, BackgroundColor3 = rgb(19, 30, 35), BackgroundTransparency = 0.12,
        BorderSizePixel = 0, TextSize = 13, Font = Enum.Font.GothamBold, ZIndex = 5})
    corner(button, 7)
    return button
end
local function scroll(parent, name)
    return make("ScrollingFrame", parent, {Name = name, BackgroundTransparency = 1,
        BorderSizePixel = 0, CanvasSize = UDim2.fromOffset(0, 0),
        ScrollBarThickness = 4, ScrollBarImageColor3 = mint,
        ScrollingDirection = Enum.ScrollingDirection.Y, ClipsDescendants = true, ZIndex = 5})
end

local tone = make("Sound", screen, {Name = "DetectionSound", SoundId = "rbxassetid://6897623656", Volume = 0.55})
local lastTone = -math.huge
local function playTone(now)
    if now - lastTone >= 0.45 then
        lastTone = now
        SoundService:PlayLocalSound(tone)
    end
end

local function card(key, caption, closeFn, accentColor)
    local frame = make("CanvasGroup", root, {Name = key, AnchorPoint = Vector2.new(1, 1),
        Size = UDim2.fromOffset(224, 72), BackgroundColor3 = rgb(31, 32, 37),
        BackgroundTransparency = 0.06, BorderSizePixel = 0, GroupTransparency = 1, ZIndex = 12})
    corner(frame, 10)
    make("Frame", frame, {Name = "Accent", BorderSizePixel = 0,
        Position = UDim2.fromOffset(0, 8), Size = UDim2.new(0, 3, 1, -16),
        BackgroundColor3 = accentColor or mint})
    local heading = label(frame, "Heading", caption, UDim2.fromOffset(10, 2),
        UDim2.new(1, -40, 0, 26), paper, 12)
    fitText(heading, 12)
    heading.Font = Enum.Font.GothamBold
    local close = textButton(frame, "Dismiss", "×")
    close.Position = UDim2.new(1, -30, 0, 0)
    close.Size = UDim2.fromOffset(30, 30)
    close.BackgroundTransparency = 1
    close.Activated:Connect(closeFn)
    local list = scroll(frame, "Detections")
    list.Position = UDim2.fromOffset(10, 28)
    list.Size = UDim2.new(1, -17, 1, -32)
    local lines = label(list, "Distances", "", UDim2.fromOffset(0, 0),
        UDim2.new(1, -6, 0, 0), paper, 12)
    lines.TextWrapped = true
    lines.AutomaticSize = Enum.AutomaticSize.Y
    lines.TextYAlignment = Enum.TextYAlignment.Top
    list.AutomaticCanvasSize = Enum.AutomaticSize.Y
    return frame, lines
end

local currentAlert
local function notify(message)
    if currentAlert then currentAlert:Destroy() end
    local frame, messageLabel = card("OpenSourceNotice", "NAZUNA ALERT", function()
        if currentAlert then currentAlert:Destroy() currentAlert = nil end
    end)
    currentAlert = frame
    frame.Size = UDim2.new(0, math.min(250, math.max(120, root.AbsoluteSize.X - 16)), 0, 76)
    messageLabel.Text = message
    frame.Position = UDim2.new(1, 16, 1, -12)
    animate(frame, 0.18, {Position = UDim2.new(1, -8, 1, -12), GroupTransparency = 0})
    playTone(os.clock())
    task.delay(7, function()
        if currentAlert == frame then frame:Destroy() currentAlert = nil end
    end)
end

local esp = {
    title = "ESP", names = {"Monster", "Car Parts", "Food"},
    enabled = {Monster = true, ["Car Parts"] = true, Food = true},
}
local tps = {title = "Teleports", names = {"Safe Zone (M)", "Return to Original Height (Y)"}}
local fast = {title = "Shortcuts", names = {"M · Safe Zone"}, enabled = {["M · Safe Zone"] = true}}
local others = {
    title = "Movement & Alerts",
    names = {"Noclip (N)", "Monster Alerts", "Anti-Void Platform", "Fast Speed", "Auto Safe Zone"},
    enabled = {["Monster Alerts"] = true, ["Anti-Void Platform"] = true},
}
local extras = {title = "Extras", names = {"Copy Discord Link"}}
local itemTp = {title = "Item Teleports"}
local sections = {esp, tps, fast, others, extras, itemTp}
local items = {
    baterry = {"Car Parts", "Battery"}, battery = {"Car Parts", "Battery"},
    jerrycan = {"Car Parts", "Jerrycan"}, bucket = {"Car Parts", "Bucket"},
    keys = {"Car Parts", "Keys"}, sparetyre = {"Car Parts", "Spare Tyre"},
    fanbelt = {"Car Parts", "Fan Belt"},
    caraotas = {"Food", "Black Beans"}, water = {"Food", "Water"},
    sardines = {"Food", "Sardines"}, cola = {"Food", "Cola"},
    papelon = {"Food", "Cane Sugar"}, plantain = {"Food", "Plantain"}, mango = {"Food", "Mango"},
}
local colors = {Monster = rgb(255, 97, 99), ["Car Parts"] = rgb(255, 202, 70), Food = rgb(105, 240, 158)}

local function itemInfo(name)
    return items[(name:lower():gsub("[%s_%-]", ""))]
end

local function anchorOf(object)
    if object:IsA("BasePart") then return object end
    if object:IsA("Model") and object.PrimaryPart then return object.PrimaryPart end
    local handle = object:FindFirstChild("Handle") or object:FindFirstChild("HumanoidRootPart")
    if handle and handle:IsA("BasePart") then return handle end
    return object:FindFirstChildWhichIsA("BasePart", true)
end

local markerFolder = make("Folder", Workspace, {Name = "OpenSourceHighlights"})
local candidates, targets, markers = {}, {}, {}
local monsterTags = {}
local function indexObject(object)
    if object:IsDescendantOf(markerFolder) then return end
    if itemInfo(object.Name) or (object:IsA("Model") and object.Name == "ElSilbon")
        or object:IsA("ProximityPrompt") or object:IsA("TextLabel") or object:IsA("TextButton") then
        candidates[object] = true
    end
end
local function forgetObject(object)
    candidates[object] = nil
end
track(Workspace.DescendantAdded:Connect(indexObject))
track(Workspace.DescendantRemoving:Connect(forgetObject))
for _, object in ipairs(Workspace:GetDescendants()) do indexObject(object) end
local function indexGuiText(object)
    if (object:IsA("TextLabel") or object:IsA("TextButton")) and not object:IsDescendantOf(screen) then
        indexObject(object)
    end
end
track(pg.DescendantAdded:Connect(indexGuiText))
track(pg.DescendantRemoving:Connect(forgetObject))
for _, object in ipairs(pg:GetDescendants()) do indexGuiText(object) end

local function geometryOwner(object)
    while object and object ~= Workspace do
        if object:IsA("BasePart") or object:IsA("Model") or object:IsA("Tool") then return object end
        object = object.Parent
    end
end

local function readItem(object)
    local info = itemInfo(object.Name)
    if object:IsA("TextLabel") or object:IsA("TextButton") then
        info = info or itemInfo(object.ContentText)
        if not info then return end
        local gui = object:FindFirstAncestorWhichIsA("BillboardGui") or object:FindFirstAncestorWhichIsA("SurfaceGui")
        if gui then return geometryOwner(gui.Adornee or gui.Parent), info end
    elseif object:IsA("ProximityPrompt") then
        info = info or itemInfo(object.ObjectText)
        if info then return geometryOwner(object.Parent), info end
    elseif info then
        if object:IsA("BasePart") or object:IsA("Tool") or object:IsA("Model") or object:IsA("Folder") then
            return object, info
        end
        if object:IsA("Attachment") then return geometryOwner(object.Parent), info end
    end
end

local function refreshMarkers()
    local wanted = {}
    for monster, tag in pairs(monsterTags) do
        if not targets[monster] or not esp.enabled.Monster then
            tag:Destroy()
            monsterTags[monster] = nil
        end
    end
    for object, target in pairs(targets) do
        if esp.enabled[target.category] then
            if target.category == "Monster" then
                local tag = monsterTags[object]
                if not tag then
                    tag = make("BillboardGui", screen, {AlwaysOnTop = true, Size = UDim2.fromOffset(150, 24),
                        StudsOffsetWorldSpace = Vector3.new(0, 3, 0)})
                    local caption = label(tag, "Name", target.caption, UDim2.new(), UDim2.fromScale(1, 1), colors.Monster, 14)
                    caption.TextXAlignment = Enum.TextXAlignment.Center
                    caption.TextStrokeTransparency = 0.2
                    monsterTags[object] = tag
                end
                tag.Adornee = anchorOf(object)
            end
            if object:IsA("BasePart") or object:IsA("Model") then
                wanted[object] = target
            else
                for _, part in ipairs(object:GetDescendants()) do
                    if part:IsA("BasePart") then wanted[part] = target end
                end
            end
        end
    end
    for object, visual in pairs(markers) do
        if not wanted[object] then
            visual:Destroy()
            markers[object] = nil
        end
    end
    for object, target in pairs(wanted) do
        local box = object:IsA("BasePart") and object.Transparency >= 1
        local class = box and "SelectionBox" or "Highlight"
        local visual = markers[object]
        if visual and visual.ClassName ~= class then visual:Destroy() visual = nil end
        if not visual then
            visual = make(class, markerFolder, {Adornee = object})
            markers[object] = visual
            if box then
                visual.LineThickness = 0.045
                visual.SurfaceTransparency = 0.82
            else
                visual.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                visual.FillTransparency = 0.45
                visual.OutlineTransparency = 0
            end
        end
        local color = colors[target.category]
        if box then
            visual.Color3, visual.SurfaceColor3 = color, color
        else
            visual.FillColor, visual.OutlineColor = color, color
        end
    end
end

local lastNearby = -math.huge
local function scanTargets(now)
    local found = {}
    for object in pairs(candidates) do
        if object:IsA("Model") and object.Name == "ElSilbon" then
            if not Players:GetPlayerFromCharacter(object) then
                found[object] = {category = "Monster", caption = "ElSilbon"}
            end
        else
            local owner, info = readItem(object)
            if owner and owner:IsDescendantOf(Workspace) then
                found[owner] = {category = info[1], caption = info[2]}
            end
        end
    end
    targets = {}
    local nearest = math.huge
    local character = player.Character
    local rootPart = character and character:FindFirstChild("HumanoidRootPart")
    for object, target in pairs(found) do
        local ancestor = object.Parent
        while ancestor and not found[ancestor] and ancestor ~= Workspace do ancestor = ancestor.Parent end
        local anchor = anchorOf(object)
        if not found[ancestor] and anchor then
            targets[object] = target
            if target.category == "Monster" and rootPart then
                nearest = math.min(nearest, (anchor.Position - rootPart.Position).Magnitude)
            end
        end
    end
    refreshMarkers()
    if others.enabled["Monster Alerts"] and nearest <= 120 and now - lastNearby >= 5 then
        notify(("ElSilbon nearby · %d studs"):format(math.floor(nearest + 0.5)))
        lastNearby = now
    end
end

local function livingCharacter()
    local character = player.Character
    local rootPart = character and character:FindFirstChild("HumanoidRootPart")
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    if rootPart and humanoid and humanoid.Health > 0 then return character, rootPart end
end

local function moveCharacter(destination)
    local character, rootPart = livingCharacter()
    if not character then notify("Wait for your character to spawn.") return end
    character:PivotTo(character:GetPivot() + (destination - rootPart.Position))
    rootPart.AssemblyLinearVelocity = Vector3.zero
    rootPart.AssemblyAngularVelocity = Vector3.zero
end

local savedY, savedCharacter
local function goToSafeZone()
    local character, rootPart = livingCharacter()
    if not character then notify("Wait for your character to spawn.") return end
    local position = rootPart.Position
    if savedCharacter ~= character then savedCharacter, savedY = character, position.Y end
    moveCharacter(Vector3.new(position.X, SAFE_Y, position.Z))
end

local function returnToHeight()
    local character, rootPart = livingCharacter()
    if not character then notify("Wait for your character to spawn.") return end
    if character ~= savedCharacter then notify("Use Safe Zone first to save your height.") return end
    local position = rootPart.Position
    moveCharacter(Vector3.new(position.X, savedY, position.Z))
    savedCharacter, savedY = nil, nil
end
track(player.CharacterRemoving:Connect(function()
    savedCharacter, savedY = nil, nil
end))

-- ============================================================
-- NOCLIP + FAST SPEED (corregido)
-- ============================================================
local noclipEnabled = false
local oldCollisions = {}

local FAST_SPEED = 45
local speedHumanoid, oldSpeed
local speedConnection, speedCharConnection

local function applySpeed()
    if speedHumanoid and speedHumanoid.Parent then
        if speedHumanoid.WalkSpeed ~= FAST_SPEED then
            speedHumanoid.WalkSpeed = FAST_SPEED
        end
    end
end

local function disconnectSpeed()
    if speedConnection then speedConnection:Disconnect() speedConnection = nil end
    if speedCharConnection then speedCharConnection:Disconnect() speedCharConnection = nil end
end

local function restoreSpeed()
    disconnectSpeed()
    if speedHumanoid and speedHumanoid.Parent then
        speedHumanoid.WalkSpeed = oldSpeed or 16
    end
    speedHumanoid, oldSpeed = nil, nil
end

local function enableSpeed()
    disconnectSpeed()
    local character = player.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    if not humanoid then
        -- Esperar al personaje si aún no existe
        speedCharConnection = player.CharacterAdded:Connect(function(newChar)
            local newHumanoid = newChar:WaitForChild("Humanoid", 10)
            if not newHumanoid then return end
            if speedConnection then speedConnection:Disconnect() speedConnection = nil end
            speedHumanoid, oldSpeed = newHumanoid, newHumanoid.WalkSpeed
            applySpeed()
            speedConnection = newHumanoid:GetPropertyChangedSignal("WalkSpeed"):Connect(applySpeed)
        end)
        return
    end
    speedHumanoid, oldSpeed = humanoid, humanoid.WalkSpeed
    applySpeed()
    -- Reaplica cada vez que el juego intente cambiar WalkSpeed
    speedConnection = humanoid:GetPropertyChangedSignal("WalkSpeed"):Connect(applySpeed)
    -- Reconecta al respawnear
    speedCharConnection = player.CharacterAdded:Connect(function(newChar)
        local newHumanoid = newChar:WaitForChild("Humanoid", 10)
        if not newHumanoid then return end
        if speedConnection then speedConnection:Disconnect() speedConnection = nil end
        speedHumanoid, oldSpeed = newHumanoid, newHumanoid.WalkSpeed
        applySpeed()
        speedConnection = newHumanoid:GetPropertyChangedSignal("WalkSpeed"):Connect(applySpeed)
    end)
end

local function restoreCollisions()
    for part, value in pairs(oldCollisions) do
        if part.Parent then part.CanCollide = value end
    end
    table.clear(oldCollisions)
end

local function setNoclip(state)
    others.enabled["Noclip (N)"] = state
    noclipEnabled = state
    if not state then restoreCollisions() end
end

track(player.CharacterRemoving:Connect(function()
    restoreCollisions()
    restoreSpeed()
end))

track(RunService.PreSimulation:Connect(function()
    local character = player.Character
    if not character then return end
    if noclipEnabled then
        for _, part in ipairs(character:GetDescendants()) do
            if part:IsA("BasePart") and part.CanCollide then
                oldCollisions[part] = true
                part.CanCollide = false
            end
        end
    end
end))

local function setOther(name, enabled)
    others.enabled[name] = enabled
    if name == "Noclip (N)" then
        setNoclip(enabled)
    elseif name == "Anti-Void Platform" then
        if enabled then createPlatform() else removePlatform() end
    elseif name == "Fast Speed" then
        if enabled then enableSpeed() else restoreSpeed() end
    end
end

local function updateMovement(dt)
    if not others.enabled["Auto Safe Zone"] then return end
    local _, part = livingCharacter()
    if part and part.Position.Y + math.min(0, part.AssemblyLinearVelocity.Y) * math.min(dt, 0.1) <= -69.52 then
        goToSafeZone()
    end
end

local nav = scroll(body, "Sections")
nav.Position = UDim2.fromOffset(6, 6)
nav.Size = UDim2.new(0.36, -8, 1, -36)
local options = scroll(body, "Options")
options.Position = UDim2.new(0.36, 2, 0, 6)
options.Size = UDim2.new(0.64, -8, 1, -36)

local footer = label(body, "Controls", "", UDim2.new(0, 8, 1, -26), UDim2.new(1, -16, 0, 24), paper, 11)
footer.BackgroundColor3 = rgb(16, 23, 28)
footer.BackgroundTransparency = 0.15
footer.TextXAlignment = Enum.TextXAlignment.Center
fitText(footer, 11)

local reopen = textButton(root, "OpenMenu", "Open Menu (O)")
reopen.Position = UDim2.fromOffset(8, 8)
reopen.Size = UDim2.fromOffset(120, 40)
reopen.Visible = false

local mobileHide = textButton(root, "MobileHide", "Hide UI")
mobileHide.AnchorPoint = Vector2.new(1, 0)
mobileHide.Position = UDim2.new(1, -8, 0, 8)
mobileHide.Size = UDim2.fromOffset(80, 36)
mobileHide.Visible = UserInputService.TouchEnabled

local active, selected = 1, 1
local rows, navButtons = {}, {}
local ROW = 46
local hint = "1–6 Sections · ↑ ↓ Row · L Select · O Menu · M Safe Zone · Y Return · N Noclip"
footer.Text = hint

local DISCORD_LINK = "https://discord.gg/gkf8sW7sYK"
local copyBox = make("TextBox", body, {
    Name = "DiscordLink", Text = DISCORD_LINK,
    ClearTextOnFocus = false, TextEditable = true, Visible = false,
    TextColor3 = ink, BackgroundColor3 = mint, TextSize = 13,
    Size = UDim2.new(0.64, -10, 0, 32), Position = UDim2.new(0.36, 3, 0, 56), ZIndex = 8,
})
corner(copyBox, 6)

local function showLink()
    copyBox.Text = DISCORD_LINK
    copyBox.Visible = true
    copyBox:CaptureFocus()
    copyBox.CursorPosition = #copyBox.Text + 1
    copyBox.SelectionStart = 1
    footer.Text = "Ctrl+C / ⌘C to copy · Enter to return"
    notify("Select Copy, or press Ctrl+C / ⌘C.")
end

local function closeLink()
    copyBox.Visible = false
    footer.Text = hint
end
copyBox.FocusLost:Connect(closeLink)

local function ensureVisible(scroller, index)
    if index <= 0 then return end
    local top = (index - 1) * ROW
    local view = scroller.AbsoluteWindowSize.Y / math.max(0.1, panelScale.Scale)
    local y = scroller.CanvasPosition.Y
    if top < y then y = top elseif top + ROW > y + view then y = top + ROW - view end
    scroller.CanvasPosition = Vector2.new(0, math.max(0, y))
end

local function paintRow(i)
    local row = rows[i]
    if not row then return end
    local rule = sections[active]
    local on = rule.enabled and rule.enabled[row.name]
    row.button.Text = (rule == tps or rule == itemTp) and "TP" or rule == extras and "LINK" or (on and "ON" or "OFF")
    row.button.BackgroundColor3 = (on or not rule.enabled) and mint or rgb(56, 66, 70)
    row.button.TextColor3 = (on or not rule.enabled) and ink or paper
    row.frame.BackgroundColor3 = i == selected and rgb(40, 72, 65) or rgb(19, 27, 32)
    row.edge.Color = i == selected and rgb(183, 166, 231) or rgb(90, 96, 119)
    row.edge.Transparency = i == selected and 0.25 or 0.76
    row.label.Font = i == selected and Enum.Font.GothamBold or Enum.Font.GothamMedium
end

local function selectRow(index, reveal)
    if #rows == 0 then selected = 0 return end
    local old = selected
    selected = math.clamp(index, 1, #rows)
    paintRow(old)
    paintRow(selected)
    if reveal then ensureVisible(options, selected) end
end

local itemIds = setmetatable({}, {__mode = "k"})
local nextItemId = 0
local function listItems()
    local entries, counts = {}, {}
    for object, target in pairs(targets) do
        if target.category ~= "Monster" and anchorOf(object) then
            if not itemIds[object] then
                nextItemId = nextItemId + 1
                itemIds[object] = nextItemId
            end
            counts[target.caption] = (counts[target.caption] or 0) + 1
            table.insert(entries, {model = object, name = target.caption, id = itemIds[object]})
        end
    end

    table.sort(entries, function(a, b)
        if a.name == b.name then return a.id < b.id end
        return a.name < b.name
    end)
    for _, entry in ipairs(entries) do
        if counts[entry.name] > 1 then
            entry.name = ("%s [#%d]"):format(entry.name, entry.id)
        end
    end
    return entries
end

local function teleportToItem(object)
    local anchor = targets[object] and object:IsDescendantOf(Workspace) and anchorOf(object)
    if not anchor then
        notify("This item is no longer available.")
        return
    end
    local cf, size = anchor.CFrame, anchor.Size
    local top = (math.abs(cf.RightVector.Y) * size.X + math.abs(cf.UpVector.Y) * size.Y
        + math.abs(cf.LookVector.Y) * size.Z) * 0.5
    moveCharacter(anchor.Position + Vector3.yAxis * (top + 3))
end

local function activate(index)
    local row = rows[index]
    if not row then return end
    selectRow(index, false)
    local rule = sections[active]
    if rule == tps then
        if index == 1 then goToSafeZone() else returnToHeight() end
    elseif rule == itemTp then
        teleportToItem(row.model)
    elseif rule == extras then
        showLink()
    elseif rule == others then
        setOther(row.name, not others.enabled[row.name])
        paintRow(index)
    else
        rule.enabled[row.name] = not rule.enabled[row.name]
        if rule == esp then refreshMarkers() end
        paintRow(index)
    end
end

local function addRow(name, model)
    local index = #rows + 1
    local frame = textButton(options, "Row", "")
    frame.Position = UDim2.fromOffset(1, (index - 1) * ROW + 1)
    frame.Size = UDim2.new(1, -7, 0, ROW - 3)
    frame.AutoButtonColor = false
    local edge = stroke(frame, mint, 1)
    local caption = label(frame, "Name", name, UDim2.fromOffset(7, 0),
        UDim2.new(1, -61, 1, 0), paper, 13)
    caption.TextWrapped = true
    fitText(caption, 13)
    local button = textButton(frame, "Action", "")
    button.AnchorPoint = Vector2.new(1, 0.5)
    button.Position = UDim2.new(1, -6, 0.5, 0)
    button.Size = UDim2.fromOffset(43, 24)
    button.TextSize = 11
    local row = {name = name, model = model, frame = frame, button = button, label = caption, edge = edge}
    rows[index] = row
    local function choose()
        if rows[index] == row then activate(index) end
    end
    frame.Activated:Connect(choose)
    button.Activated:Connect(choose)
    paintRow(index)
end

local function rebuild(entries, keepSelection)
    local chosen = keepSelection and rows[selected] and rows[selected].model
    local previousIndex, previousScroll = selected, options.CanvasPosition
    for _, row in ipairs(rows) do row.frame:Destroy() end
    table.clear(rows)
    selected = 1
    if sections[active] == itemTp then
        entries = entries or listItems()
        for i, entry in ipairs(entries) do
            addRow(entry.name, entry.model)
            if entry.model == chosen then previousIndex = i end
        end
        footer.Text = #entries == 0 and "No items are available." or hint
    else
        for _, name in ipairs(sections[active].names) do addRow(name) end
    end
    options.CanvasSize = UDim2.fromOffset(0, #rows * ROW)
    options.CanvasPosition = keepSelection and previousScroll or Vector2.zero
    if keepSelection then selectRow(previousIndex, false) end
end

local function refreshItemRows()
    if sections[active] ~= itemTp then return end
    local entries = listItems()
    if #entries == #rows then
        local same = true
        for i, entry in ipairs(entries) do
            if rows[i].model ~= entry.model or rows[i].name ~= entry.name then
                same = false
                break
            end
        end
        if same then return end
    end
    rebuild(entries, true)
end

local function bulkButton(caption, side, enabled)
    local button = textButton(body, enabled and "EnableAll" or "DisableAll", caption)
    button.Position = UDim2.new(0.36 + side * 0.32, 2, 0, 6)
    button.Size = UDim2.new(0.32, -6, 0, 24)
    button.BackgroundColor3 = enabled and mint or Color3.fromRGB(58, 41, 45)
    button.TextColor3 = enabled and ink or paper
    fitText(button, 13)
    button.Activated:Connect(function()
        local rule = sections[active]
        if not rule.enabled then return end
        for index, row in ipairs(rows) do
            if rule == others then setOther(row.name, enabled) else rule.enabled[row.name] = enabled end
            paintRow(index)
        end
        if rule == esp then refreshMarkers() end
    end)
    return button
end
local enableAll = bulkButton("Enable All", 0, true)
local disableAll = bulkButton("Disable All", 1, false)

local function switchSection(index)
    if not sections[index] then return end
    closeLink()
    active = index
    local hasToggles = sections[index].enabled ~= nil
    enableAll.Visible = hasToggles
    disableAll.Visible = hasToggles
    local toolbarHeight = hasToggles and 28 or 0
    options.Position = UDim2.new(0.36, 2, 0, 6 + toolbarHeight)
    options.Size = UDim2.new(0.64, -8, 1, -36 - toolbarHeight)
    for i, button in ipairs(navButtons) do
        button.BackgroundColor3 = i == index and rgb(199, 186, 237) or rgb(29, 32, 46)
        button.Caption.TextColor3 = i == index and ink or paper
        button.Shortcut.TextColor3 = i == index and rgb(68, 56, 90) or rgb(192, 183, 216)
    end
    ensureVisible(nav, index)
    rebuild()
end

for i, rule in ipairs(sections) do
    local button = textButton(nav, "Section" .. i, "")
    local keyLabel = label(button, "Shortcut", tostring(i), UDim2.fromOffset(4, 0),
        UDim2.new(0, 22, 1, 0), rgb(192, 183, 216), 11)
    keyLabel.Font = Enum.Font.Code
    keyLabel.TextXAlignment = Enum.TextXAlignment.Center
    local sectionLabel = label(button, "Caption", rule.title, UDim2.fromOffset(29, 0),
        UDim2.new(1, -34, 1, 0), paper, 13)
    sectionLabel.TextWrapped = true
    fitText(sectionLabel, 13)
    button.Position = UDim2.fromOffset(1, (i - 1) * ROW + 1)
    button.Size = UDim2.new(1, -7, 0, ROW - 3)
    button.TextWrapped = true
    fitText(button, 13)
    button.Activated:Connect(function() switchSection(i) end)
    navButtons[i] = button
end
nav.CanvasSize = UDim2.fromOffset(0, #sections * ROW)
switchSection(1)

local function setPanelVisible(visible)
    panel.Visible = visible
    reopen.Visible = not visible
    mobileHide.Visible = visible and UserInputService.TouchEnabled
    stopDrag()
end
reopen.Activated:Connect(function() setPanelVisible(true) end)
mobileHide.Activated:Connect(function() setPanelVisible(false) end)

local noclipButton = textButton(root, "MobileNoclip", "Noclip")
noclipButton.AnchorPoint = Vector2.new(1, 0)
noclipButton.Position = UDim2.new(1, -8, 0, 52)
noclipButton.Size = UDim2.fromOffset(80, 36)
noclipButton.Visible = UserInputService.TouchEnabled
noclipButton.Activated:Connect(function()
    setNoclip(not noclipEnabled)
    noclipButton.BackgroundColor3 = noclipEnabled and mint or rgb(19, 30, 35)
    noclipButton.TextColor3 = noclipEnabled and ink or paper
end)

local digits = {}
local bindings = {
    Enum.KeyCode.O, Enum.KeyCode.M, Enum.KeyCode.Y, Enum.KeyCode.L,
    Enum.KeyCode.N, Enum.KeyCode.Up, Enum.KeyCode.Down,
}
for i, name in ipairs({"One", "Two", "Three", "Four", "Five", "Six"}) do
    for _, key in ipairs({Enum.KeyCode[name], Enum.KeyCode["Keypad" .. name]}) do
        digits[key] = i
        table.insert(bindings, key)
    end
end

local actionName = "OpenSourceScriptMenu"
local function handleKey(_, state, input)
    local pass = Enum.ContextActionResult.Pass
    if state ~= Enum.UserInputState.Begin then return pass end
    if UserInputService:GetFocusedTextBox() or GuiService.MenuIsOpen then return pass end

    local key = input.KeyCode

    if key == Enum.KeyCode.O then
        setPanelVisible(not panel.Visible)
        return Enum.ContextActionResult.Sink
    end

    if key == Enum.KeyCode.N then
        setNoclip(not noclipEnabled)
        noclipButton.BackgroundColor3 = noclipEnabled and mint or rgb(19, 30, 35)
        noclipButton.TextColor3 = noclipEnabled and ink or paper
        if sections[active] == others then rebuild() end
        return Enum.ContextActionResult.Sink
    end

    if key == Enum.KeyCode.M and fast.enabled[fast.names[1]] then
        goToSafeZone()
        return Enum.ContextActionResult.Sink
    end
    if key == Enum.KeyCode.Y then
        returnToHeight()
        return Enum.ContextActionResult.Sink
    end

    if not panel.Visible or minimized then return pass end

    if digits[key] then switchSection(digits[key])
    elseif key == Enum.KeyCode.Up then selectRow(selected - 1, true)
    elseif key == Enum.KeyCode.Down then selectRow(selected + 1, true)
    elseif key == Enum.KeyCode.L then activate(selected)
    else return pass end
    return Enum.ContextActionResult.Sink
end
ContextActionService:BindActionAtPriority(actionName, handleKey, false,
    Enum.ContextActionPriority.High.Value + 1, table.unpack(bindings))

onShutdown = function()
    ContextActionService:UnbindAction(actionName)
    setOther("Noclip (N)", false)
    setOther("Fast Speed", false)
    markerFolder:Destroy()
    removePlatform()
end

notify("M = Safe Zone · Y = Return · N = Noclip")
scanTargets(os.clock())

local scanElapsed = 0
track(RunService.Heartbeat:Connect(function(dt)
    updateMovement(dt)
    scanElapsed = scanElapsed + dt
    if scanElapsed >= 0.35 then
        scanElapsed = 0
        scanTargets(os.clock())
        refreshItemRows()
    end
end))
