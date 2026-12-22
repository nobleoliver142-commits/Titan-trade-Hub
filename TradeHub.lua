-- TITAN TOWER DEFENSE | TRADE HUB v0.1
-- Calculadora informativa. No automatiza ni modifica intercambios.

local Players = game:GetService("Players")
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
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.Parent = parent

local function make(className, properties, parentObject)
    local object = Instance.new(className)
    for key, value in pairs(properties) do
        object[key] = value
    end
    object.Parent = parentObject
    return object
end

local frame = make("Frame", {
    Name = "Main",
    Size = UDim2.new(0, 340, 0, 445),
    Position = UDim2.new(0.5, -170, 0.5, -222),
    BackgroundColor3 = Color3.fromRGB(24, 27, 36),
    BorderSizePixel = 0,
}, gui)
make("UICorner", {CornerRadius = UDim.new(0, 12)}, frame)

local titleBar = make("Frame", {
    Size = UDim2.new(1, 0, 0, 42),
    BackgroundColor3 = Color3.fromRGB(45, 65, 110),
    BorderSizePixel = 0,
}, frame)
make("UICorner", {CornerRadius = UDim.new(0, 12)}, titleBar)
make("TextLabel", {
    Size = UDim2.new(1, -80, 1, 0),
    Position = UDim2.new(0, 10, 0, 0),
    BackgroundTransparency = 1,
    Text = "TITAN TOWER DEFENSE | TRADE HUB",
    TextColor3 = Color3.new(1, 1, 1),
    TextSize = 13,
    Font = Enum.Font.GothamBold,
    TextXAlignment = Enum.TextXAlignment.Left,
}, titleBar)

local minimizeButton = make("TextButton", {
    Name = "Minimize",
    Size = UDim2.new(0, 30, 0, 30),
    Position = UDim2.new(1, -72, 0, 6),
    BackgroundColor3 = Color3.fromRGB(75, 90, 120),
    Text = "-",
    TextColor3 = Color3.new(1, 1, 1),
    TextSize = 20,
    Font = Enum.Font.GothamBold,
}, titleBar)

make("TextButton", {
    Name = "Close",
    Size = UDim2.new(0, 30, 0, 30),
    Position = UDim2.new(1, -36, 0, 6),
    BackgroundColor3 = Color3.fromRGB(170, 65, 65),
    Text = "X",
    TextColor3 = Color3.new(1, 1, 1),
    TextSize = 14,
    Font = Enum.Font.GothamBold,
}, titleBar).MouseButton1Click:Connect(function()
    gui:Destroy()
end)

local isMinimized = false
local fullSize = frame.Size
minimizeButton.MouseButton1Click:Connect(function()
    isMinimized = not isMinimized
    for _, child in ipairs(frame:GetChildren()) do
        if child ~= titleBar then
            child.Visible = not isMinimized
        end
    end
    frame.Size = isMinimized and UDim2.new(0, 340, 0, 42) or fullSize
    minimizeButton.Text = isMinimized and "+" or "-"
end)

-- Permite mover la ventana arrastrando la barra superior.
local dragging, dragInput, dragStart, startPosition

titleBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPosition = frame.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

titleBar.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)

game:GetService("UserInputService").InputChanged:Connect(function(input)
    if dragging and input == dragInput then
        local delta = input.Position - dragStart
        frame.Position = UDim2.new(
            startPosition.X.Scale,
            startPosition.X.Offset + delta.X,
            startPosition.Y.Scale,
            startPosition.Y.Offset + delta.Y
        )
    end
end)

local function makeLabel(text, x, y, width, height, parentObject)
    return make("TextLabel", {
        Position = UDim2.new(0, x, 0, y),
        Size = UDim2.new(0, width, 0, height),
        BackgroundTransparency = 1,
        Text = text,
        TextColor3 = Color3.new(1, 1, 1),
        TextSize = 13,
        Font = Enum.Font.GothamBold,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Top,
        TextWrapped = true,
    }, parentObject or frame)
end

local function makeButton(text, x, y, width, color)
    local button = make("TextButton", {
        Position = UDim2.new(0, x, 0, y),
        Size = UDim2.new(0, width, 0, 34),
        BackgroundColor3 = color,
        Text = text,
        TextColor3 = Color3.new(1, 1, 1),
        TextSize = 12,
        Font = Enum.Font.GothamBold,
        AutoButtonColor = true,
    }, frame)
    make("UICorner", {CornerRadius = UDim.new(0, 7)}, button)
    return button
end

local nameBox = make("TextBox", {
    Position = UDim2.new(0, 12, 0, 56),
    Size = UDim2.new(0, 190, 0, 36),
    BackgroundColor3 = Color3.fromRGB(43, 47, 60),
    PlaceholderText = "Nombre de unidad",
    Text = "",
    TextColor3 = Color3.new(1, 1, 1),
    PlaceholderColor3 = Color3.fromRGB(170, 170, 180),
    TextSize = 12,
    Font = Enum.Font.Gotham,
    ClearTextOnFocus = false,
}, frame)
make("UICorner", {CornerRadius = UDim.new(0, 7)}, nameBox)

local valueBox = make("TextBox", {
    Position = UDim2.new(0, 210, 0, 56),
    Size = UDim2.new(0, 118, 0, 36),
    BackgroundColor3 = Color3.fromRGB(43, 47, 60),
    PlaceholderText = "Valor",
    Text = "",
    TextColor3 = Color3.new(1, 1, 1),
    PlaceholderColor3 = Color3.fromRGB(170, 170, 180),
    TextSize = 12,
    Font = Enum.Font.Gotham,
    ClearTextOnFocus = false,
}, frame)
make("UICorner", {CornerRadius = UDim.new(0, 7)}, valueBox)

makeLabel("TU OFERTA (lo que entregas)", 14, 101, 150, 22)
makeLabel("SU OFERTA (lo que recibes)", 178, 101, 150, 22)

local yourList = make("TextLabel", {
    Position = UDim2.new(0, 12, 0, 126),
    Size = UDim2.new(0, 153, 0, 105),
    BackgroundColor3 = Color3.fromRGB(35, 42, 51),
    Text = "Sin unidades",
    TextColor3 = Color3.fromRGB(220, 230, 225),
    TextSize = 12,
    Font = Enum.Font.Gotham,
    TextXAlignment = Enum.TextXAlignment.Left,
    TextYAlignment = Enum.TextYAlignment.Top,
    TextWrapped = true,
}, frame)
make("UICorner", {CornerRadius = UDim.new(0, 7)}, yourList)

local theirList = make("TextLabel", {
    Position = UDim2.new(0, 175, 0, 126),
    Size = UDim2.new(0, 153, 0, 105),
    BackgroundColor3 = Color3.fromRGB(35, 42, 51),
    Text = "Sin unidades",
    TextColor3 = Color3.fromRGB(220, 230, 245),
    TextSize = 12,
    Font = Enum.Font.Gotham,
    TextXAlignment = Enum.TextXAlignment.Left,
    TextYAlignment = Enum.TextYAlignment.Top,
    TextWrapped = true,
}, frame)
make("UICorner", {CornerRadius = UDim.new(0, 7)}, theirList)

local yourTotalLabel = makeLabel("Total: 0", 14, 237, 150, 22)
local theirTotalLabel = makeLabel("Total: 0", 178, 237, 150, 22)

local yourButton = makeButton("+ TU OFERTA", 12, 266, 153, Color3.fromRGB(40, 125, 85))
local theirButton = makeButton("+ SU OFERTA", 175, 266, 153, Color3.fromRGB(55, 95, 165))

local resultBox = make("Frame", {
    Position = UDim2.new(0, 12, 0, 311),
    Size = UDim2.new(1, -24, 0, 65),
    BackgroundColor3 = Color3.fromRGB(43, 47, 60),
    BorderSizePixel = 0,
}, frame)
make("UICorner", {CornerRadius = UDim.new(0, 8)}, resultBox)

local resultLabel = make("TextLabel", {
    Name = "Result",
    Size = UDim2.new(1, -12, 1, -8),
    Position = UDim2.new(0, 6, 0, 4),
    BackgroundTransparency = 1,
    Text = "FAIR\nDiferencia: 0",
    TextColor3 = Color3.new(1, 1, 1),
    TextSize = 15,
    Font = Enum.Font.GothamBold,
    TextWrapped = true,
}, resultBox)

local yourItems, theirItems = {}, {}
local yourTotal, theirTotal = 0, 0

local function renderList(items)
    if #items == 0 then return "Sin unidades" end
    local lines = {}
    for index, item in ipairs(items) do
        table.insert(lines, item.name .. " (" .. tostring(item.value) .. ")")
    end
    return table.concat(lines, "\n")
end

local function update()
    yourList.Text = renderList(yourItems)
    theirList.Text = renderList(theirItems)
    yourTotalLabel.Text = "Total: " .. tostring(yourTotal)
    theirTotalLabel.Text = "Total: " .. tostring(theirTotal)

    local difference = yourTotal - theirTotal
    local result
    if difference > 0 then
        result = "LOSE - entregas más valor"
    elseif difference < 0 then
        result = "WIN - recibes más valor"
    else
        result = "FAIR - valores iguales"
    end
    resultLabel.Text = result .. "\nDiferencia: " .. tostring(math.abs(difference))
end

local function addItem(side)
    local unitName = nameBox.Text:gsub("^%s*(.-)%s*$", "%1")
    local value = tonumber(valueBox.Text)
    if unitName == "" or not value or value < 0 then
        resultLabel.Text = "Escribe una unidad y un valor numérico válido."
        return
    end

    local item = {name = unitName, value = value}
    if side == "your" then
        table.insert(yourItems, item)
        yourTotal = yourTotal + value
    else
        table.insert(theirItems, item)
        theirTotal = theirTotal + value
    end

    nameBox.Text = ""
    valueBox.Text = ""
    update()
end

yourButton.MouseButton1Click:Connect(function()
    addItem("your")
end)

theirButton.MouseButton1Click:Connect(function()
    addItem("their")
end)

local clearButton = makeButton("LIMPIAR INTERCAMBIO", 12, 390, 316, Color3.fromRGB(155, 65, 65))
clearButton.MouseButton1Click:Connect(function()
    table.clear(yourItems)
    table.clear(theirItems)
    yourTotal, theirTotal = 0, 0
    update()
end)

makeLabel("Prototipo: introduce los valores manualmente. No ejecuta trades.", 14, 427, 315, 15).TextSize = 9
update()
print("Titan Tower Defense Trade Hub v0.1 loaded")
