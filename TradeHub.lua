
-- TITAN TOWER DEFENSE TRADE HUB
-- VERSION: 0.2

local CoreGui = game:GetService("CoreGui")

local parent = CoreGui
pcall(function()
    if gethui then
        parent = gethui()
    end
end)

local old = parent:FindFirstChild("TitanTradeHub")
if old then old:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "TitanTradeHub"
gui.ResetOnSpawn = false
gui.Parent = parent

local function create(class, props, target)
    local obj = Instance.new(class)
    for k, v in pairs(props) do
        obj[k] = v
    end
    obj.Parent = target
    return obj
end

local frame = create("Frame", {
    Size = UDim2.fromOffset(340, 430),
    Position = UDim2.new(0.5, -170, 0.5, -215),
    BackgroundColor3 = Color3.fromRGB(24, 27, 36),
    BorderSizePixel = 0
}, gui)

create("UICorner", {
    CornerRadius = UDim.new(0, 12)
}, frame)

-- HEADER

local header = create("Frame", {
    Size = UDim2.new(1, 0, 0, 42),
    BackgroundColor3 = Color3.fromRGB(45, 65, 110),
    BorderSizePixel = 0
}, frame)

create("UICorner", {
    CornerRadius = UDim.new(0, 12)
}, header)

create("TextLabel", {
    Position = UDim2.fromOffset(8, 0),
    Size = UDim2.new(1, -125, 1, 0),
    BackgroundTransparency = 1,
    Text = "TRADE HUB v0.2",
    TextColor3 = Color3.new(1, 1, 1),
    TextSize = 14,
    Font = Enum.Font.GothamBold
}, header)

-- MINIMIZE BUTTON

local minimize = create("TextButton", {
    Position = UDim2.new(1, -90, 0, 5),
    Size = UDim2.fromOffset(25, 30),
    BackgroundColor3 = Color3.fromRGB(65, 90, 140),
    Text = "-",
    TextColor3 = Color3.new(1, 1, 1),
    TextSize = 20,
    Font = Enum.Font.GothamBold
}, header)

-- CLOSE BUTTON

local close = create("TextButton", {
    Position = UDim2.new(1, -32, 0, 5),
    Size = UDim2.fromOffset(25, 30),
    BackgroundColor3 = Color3.fromRGB(170, 55, 55),
    Text = "X",
    TextColor3 = Color3.new(1, 1, 1),
    TextSize = 14,
    Font = Enum.Font.GothamBold
}, header)

-- RESTORE BUTTON

local restore = create("TextButton", {
    Size = UDim2.fromOffset(100, 38),
    Position = UDim2.new(0, 10, 0, 10),
    BackgroundColor3 = Color3.fromRGB(45, 65, 110),
    Text = "TRADE HUB +",
    TextColor3 = Color3.new(1, 1, 1),
    TextSize = 13,
    Font = Enum.Font.GothamBold,
    Visible = false
}, gui)

create("UICorner", {
    CornerRadius = UDim.new(0, 8)
}, restore)

-- MINIMIZE / RESTORE / CLOSE


-- TITAN TOWER DEFENSE TRADE HUB
-- VERSION: 0.2

local CoreGui = game:GetService("CoreGui")

local parent = CoreGui
pcall(function()
    if gethui then
        parent = gethui()
    end
end)

local old = parent:FindFirstChild("TitanTradeHub")
if old then old:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "TitanTradeHub"
gui.ResetOnSpawn = false
gui.Parent = parent

local function create(class, props, target)
    local obj = Instance.new(class)
    for k, v in pairs(props) do
        obj[k] = v
    end
    obj.Parent = target
    return obj
end

local frame = create("Frame", {
    Size = UDim2.fromOffset(340, 430),
    Position = UDim2.new(0.5, -170, 0.5, -215),
    BackgroundColor3 = Color3.fromRGB(24, 27, 36),
    BorderSizePixel = 0
}, gui)

create("UICorner", {
    CornerRadius = UDim.new(0, 12)
}, frame)

-- HEADER

local header = create("Frame", {
    Size = UDim2.new(1, 0, 0, 42),
    BackgroundColor3 = Color3.fromRGB(45, 65, 110),
    BorderSizePixel = 0
}, frame)

create("UICorner", {
    CornerRadius = UDim.new(0, 12)
}, header)

create("TextLabel", {
    Position = UDim2.fromOffset(8, 0),
    Size = UDim2.new(1, -125, 1, 0),
    BackgroundTransparency = 1,
    Text = "TRADE HUB v0.2",
    TextColor3 = Color3.new(1, 1, 1),
    TextSize = 14,
    Font = Enum.Font.GothamBold
}, header)

-- MINIMIZE BUTTON

local minimize = create("TextButton", {
    Position = UDim2.new(1, -90, 0, 5),
    Size = UDim2.fromOffset(25, 30),
    BackgroundColor3 = Color3.fromRGB(65, 90, 140),
    Text = "-",
    TextColor3 = Color3.new(1, 1, 1),
    TextSize = 20,
    Font = Enum.Font.GothamBold
}, header)

-- CLOSE BUTTON

local close = create("TextButton", {
    Position = UDim2.new(1, -32, 0, 5),
    Size = UDim2.fromOffset(25, 30),
    BackgroundColor3 = Color3.fromRGB(170, 55, 55),
    Text = "X",
    TextColor3 = Color3.new(1, 1, 1),
    TextSize = 14,
    Font = Enum.Font.GothamBold
}, header)

-- RESTORE BUTTON

local restore = create("TextButton", {
    Size = UDim2.fromOffset(100, 38),
    Position = UDim2.new(0, 10, 0, 10),
    BackgroundColor3 = Color3.fromRGB(45, 65, 110),
    Text = "TRADE HUB +",
    TextColor3 = Color3.new(1, 1, 1),
    TextSize = 13,
    Font = Enum.Font.GothamBold,
    Visible = false
}, gui)

create("UICorner", {
    CornerRadius = UDim.new(0, 8)
}, restore)

-- MINIMIZE / RESTORE / CLOSE

local minimized = false

minimize.MouseButton1Click:Connect(function()
    minimized = true
    frame.Visible = false
    restore.Visible = true
    restore.Position = UDim2.new(
        0, frame.Position.X.Offset,
        0, frame.Position.Y.Offset
    )
end)

restore.MouseButton1Click:Connect(function()
    minimized = false
    frame.Visible = true
    restore.Visible = false
end)

close.MouseButton1Click:Connect(function()
    gui:Destroy()
end)

-- DRAG WINDOW

local UserInputService =
    game:GetService("UserInputService")

local dragging = false
local dragStart
local startPos

header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = frame.Position
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and (
        input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch
    ) then
        local delta = input.Position - dragStart
        frame.Position = UDim2.new(
            startPos.X.Scale,
            startPos.X.Offset + delta.X,
            startPos.Y.Scale,
            startPos.Y.Offset + delta.Y
        )
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

-- INPUTS

local nameBox = create("TextBox", {
    Position = UDim2.fromOffset(12, 58),
    Size = UDim2.fromOffset(190, 36),
    BackgroundColor3 = Color3.fromRGB(43, 47, 60),
    PlaceholderText = "Nombre de unidad",
    Text = "",
    TextColor3 = Color3.new(1, 1, 1),
    TextSize = 13,
    ClearTextOnFocus = false
}, frame)

local valueBox = create("TextBox", {
    Position = UDim2.fromOffset(210, 58),
    Size = UDim2.fromOffset(118, 36),
    BackgroundColor3 = Color3.fromRGB(43, 47, 60),
    PlaceholderText = "Valor",
    Text = "",
    TextColor3 = Color3.new(1, 1, 1),
    TextSize = 13,
    ClearTextOnFocus = false
}, frame)

local function makeLabel(text, x, y, w, h)
    return create("TextLabel", {
        Position = UDim2.fromOffset(x, y),
        Size = UDim2.fromOffset(w, h),
        BackgroundTransparency = 1,
        Text = text,
        TextColor3 = Color3.new(1, 1, 1),
        TextSize = 14,
        Font = Enum.Font.GothamBold,
        TextWrapped = true
    }, frame)
end

makeLabel("TU OFERTA", 15, 108, 145, 25)
makeLabel("SU OFERTA", 180, 108, 145, 25)

local yourList = makeLabel("", 15, 140, 145, 75)
local theirList = makeLabel("", 180, 140, 145, 75)

yourList.TextYAlignment = Enum.TextYAlignment.Top
theirList.TextYAlignment = Enum.TextYAlignment.Top

local yourTotal = 0
local theirTotal = 0
local yourItems = {}
local theirItems = {}

local resultLabel = create("TextLabel", {
    Name = "Result",
    Position = UDim2.fromOffset(12, 305),
    Size = UDim2.new(1, -24, 0, 45),
    BackgroundColor3 = Color3.fromRGB(43, 47, 60),
    Text = "FAIR | Diferencia: 0",
    TextColor3 = Color3.new(1, 1, 1),
    TextSize = 15,
    Font = Enum.Font.GothamBold
}, frame)

local yourTotalLabel = makeLabel("Total: 0", 15, 260, 145, 25)
local theirTotalLabel = makeLabel("Total: 0", 180, 260, 145, 25)

local function update()
    yourList.Text = table.concat(yourItems, "\n")
    theirList.Text = table.concat(theirItems, "\n")

    yourTotalLabel.Text = "Total: " .. yourTotal
    theirTotalLabel.Text = "Total: " .. theirTotal

    local difference = theirTotal - yourTotal
    local result = "FAIR"

    if difference > 0 then
        result = "WIN"
    elseif difference < 0 then
        result = "LOSE"
    end

    resultLabel.Text = result ..
        " | Diferencia: " .. difference
end

local function addItem(side)
    local name = nameBox.Text
    local value = tonumber(valueBox.Text)

    if name == "" or not value or value < 0 then
        return
    end

    if side == "your" then
        table.insert(yourItems, name .. " (" .. value .. ")")
        yourTotal = yourTotal + value
    else
        table.insert(theirItems, name .. " (" .. value .. ")")
        theirTotal = theirTotal + value
    end

    nameBox.Text = ""
    valueBox.Text = ""
    update()
end

-- ADD BUTTONS

create("TextButton", {
    Position = UDim2.fromOffset(15, 215),
    Size = UDim2.fromOffset(145, 35),
    BackgroundColor3 = Color3.fromRGB(40, 135, 90),
    Text = "+ TU OFERTA",
    TextColor3 = Color3.new(1, 1, 1),
    TextSize = 13
}, frame).MouseButton1Click:Connect(function()
    addItem("your")
end)

create("TextButton", {
    Position = UDim2.fromOffset(180, 215),
    Size = UDim2.fromOffset(145, 35),
    BackgroundColor3 = Color3.fromRGB(55, 100, 180),
    Text = "+ SU OFERTA",
    TextColor3 = Color3.new(1, 1, 1),
    TextSize = 13
}, frame).MouseButton1Click:Connect(function()
    addItem("their")
end)

-- CLEAR BUTTON

create("TextButton", {
    Position = UDim2.fromOffset(12, 365),
    Size = UDim2.new(1, -24, 0, 35),
    BackgroundColor3 = Color3.fromRGB(160, 65, 65),
    Text = "LIMPIAR INTERCAMBIO",
    TextColor3 = Color3.new(1, 1, 1),
    TextSize = 13
}, frame).MouseButton1Click:Connect(function()
    yourTotal = 0
    theirTotal = 0
    table.clear(yourItems)
    table.clear(theirItems)
    update()
end)

update()

print("Titan Tower Defense Trade Hub v0.2 loaded!")


-- DRAG WINDOW

local UserInputService =
    game:GetService("UserInputService")

local dragging = false
local dragStart
local startPos

header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = frame.Position
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and (
        input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch
    ) then
        local delta = input.Position - dragStart
        frame.Position = UDim2.new(
            startPos.X.Scale,
            startPos.X.Offset + delta.X,
            startPos.Y.Scale,
            startPos.Y.Offset + delta.Y
        )
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

-- INPUTS

local nameBox = create("TextBox", {
    Position = UDim2.fromOffset(12, 58),
    Size = UDim2.fromOffset(190, 36),
    BackgroundColor3 = Color3.fromRGB(43, 47, 60),
    PlaceholderText = "Nombre de unidad",
    Text = "",
    TextColor3 = Color3.new(1, 1, 1),
    TextSize = 13,
    ClearTextOnFocus = false
}, frame)

local valueBox = create("TextBox", {
    Position = UDim2.fromOffset(210, 58),
    Size = UDim2.fromOffset(118, 36),
    BackgroundColor3 = Color3.fromRGB(43, 47, 60),
    PlaceholderText = "Valor",
    Text = "",
    TextColor3 = Color3.new(1, 1, 1),
    TextSize = 13,
    ClearTextOnFocus = false
}, frame)

local function makeLabel(text, x, y, w, h)
    return create("TextLabel", {
        Position = UDim2.fromOffset(x, y),
        Size = UDim2.fromOffset(w, h),
        BackgroundTransparency = 1,
        Text = text,
        TextColor3 = Color3.new(1, 1, 1),
        TextSize = 14,
        Font = Enum.Font.GothamBold,
        TextWrapped = true
    }, frame)
end

makeLabel("TU OFERTA", 15, 108, 145, 25)
makeLabel("SU OFERTA", 180, 108, 145, 25)

local yourList = makeLabel("", 15, 140, 145, 75)
local theirList = makeLabel("", 180, 140, 145, 75)

yourList.TextYAlignment = Enum.TextYAlignment.Top
theirList.TextYAlignment = Enum.TextYAlignment.Top

local yourTotal = 0
local theirTotal = 0
local yourItems = {}
local theirItems = {}

local resultLabel = create("TextLabel", {
    Name = "Result",
    Position = UDim2.fromOffset(12, 305),
    Size = UDim2.new(1, -24, 0, 45),
    BackgroundColor3 = Color3.fromRGB(43, 47, 60),
    Text = "FAIR | Diferencia: 0",
    TextColor3 = Color3.new(1, 1, 1),
    TextSize = 15,
    Font = Enum.Font.GothamBold
}, frame)

local yourTotalLabel = makeLabel("Total: 0", 15, 260, 145, 25)
local theirTotalLabel = makeLabel("Total: 0", 180, 260, 145, 25)

local function update()
    yourList.Text = table.concat(yourItems, "\n")
    theirList.Text = table.concat(theirItems, "\n")

    yourTotalLabel.Text = "Total: " .. yourTotal
    theirTotalLabel.Text = "Total: " .. theirTotal

    local difference = theirTotal - yourTotal
    local result = "FAIR"

    if difference > 0 then
        result = "WIN"
    elseif difference < 0 then
        result = "LOSE"
    end

    resultLabel.Text = result ..
        " | Diferencia: " .. difference
end

local function addItem(side)
    local name = nameBox.Text
    local value = tonumber(valueBox.Text)

    if name == "" or not value or value < 0 then
        return
    end

    if side == "your" then
        table.insert(yourItems, name .. " (" .. value .. ")")
        yourTotal = yourTotal + value
    else
        table.insert(theirItems, name .. " (" .. value .. ")")
        theirTotal = theirTotal + value
    end

    nameBox.Text = ""
    valueBox.Text = ""
    update()
end

-- ADD BUTTONS

create("TextButton", {
    Position = UDim2.fromOffset(15, 215),
    Size = UDim2.fromOffset(145, 35),
    BackgroundColor3 = Color3.fromRGB(40, 135, 90),
    Text = "+ TU OFERTA",
    TextColor3 = Color3.new(1, 1, 1),
    TextSize = 13
}, frame).MouseButton1Click:Connect(function()
    addItem("your")
end)

create("TextButton", {
    Position = UDim2.fromOffset(180, 215),
    Size = UDim2.fromOffset(145, 35),
    BackgroundColor3 = Color3.fromRGB(55, 100, 180),
    Text = "+ SU OFERTA",
    TextColor3 = Color3.new(1, 1, 1),
    TextSize = 13
}, frame).MouseButton1Click:Connect(function()
    addItem("their")
end)

-- CLEAR BUTTON

create("TextButton", {
    Position = UDim2.fromOffset(12, 365),
    Size = UDim2.new(1, -24, 0, 35),
    BackgroundColor3 = Color3.fromRGB(160, 65, 65),
    Text = "LIMPIAR INTERCAMBIO",
    TextColor3 = Color3.new(1, 1, 1),
    TextSize = 13
}, frame).MouseButton1Click:Connect(function()
    yourTotal = 0
    theirTotal = 0
    table.clear(yourItems)
    table.clear(theirItems)
    update()
end)

update()

print("Titan Tower Defense Trade Hub v0.2 loaded!")
