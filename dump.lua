local screenGui = Instance.new("ScreenGui")
screenGui.Name = "DumpGui"
screenGui.Parent = game.CoreGui

-- Frame für die Verzeichniswahl
local folderFrame = Instance.new("Frame")
folderFrame.Size = UDim2.new(0, 300, 0, 200)
folderFrame.Position = UDim2.new(0, 50, 0, 50)
folderFrame.Parent = screenGui

-- TextBox für den Zielpfad
local folderTextBox = Instance.new("TextBox")
folderTextBox.Size = UDim2.new(1, -10, 0, 40)
folderTextBox.Position = UDim2.new(0, 5, 0, 5)
folderTextBox.Parent = folderFrame
folderTextBox.PlaceholderText = "Folder path"

-- Button zum Dumpen
local dumpButton = Instance.new("TextButton")
dumpButton.Size = UDim2.new(1, -10, 0, 40)
dumpButton.Position = UDim2.new(0, 5, 0, 50)
dumpButton.Parent = folderFrame
dumpButton.Text = "Dump"

-- --------------------------------------------------------------------
-- 2. Funktion zum Dumpen des Workspace
-- --------------------------------------------------------------------
local function dumpWorkspace(folderPath)
    print("Starting dump to " .. folderPath)

    -- Durchlaufe alle Kinder des Workspace
    for _, obj in pairs(workspace:GetChildren()) do
        local filePath = folderPath .. "/" .. obj.Name .. ".txt"
        local content = "Name: " .. obj.Name .. "\n"
        content = content .. "Class: " .. obj.ClassName .. "\n"
        content = content .. "Position: " .. tostring(obj.Position) .. "\n"
        if obj:IsA("Script") or obj:IsA("LocalScript") then
            content = content .. "Script content:\n" .. (obj.Source or "") .. "\n"
        end
        writefile(filePath, content)
    end

    -- Dumpen des Skripts selbst
    local scriptPath = folderPath .. "/dump.lua"
    writefile(scriptPath, script.Source)
    print("Dump completed to " .. folderPath)
end

-- --------------------------------------------------------------------
-- 3. Ereignisbehandlung für den Dump-Button
-- --------------------------------------------------------------------
dumpButton.MouseButton1Click:Connect(function()
    local path = folderTextBox.Text
    if path == "" then
        warn("Folder path is empty")
        return
    end
    dumpWorkspace(path)
end)
