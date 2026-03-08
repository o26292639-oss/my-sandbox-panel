local OrionLib = loadstring(game:HttpGet(('https://raw.githubusercontent.com/shlexware/Orion/main/source')))()

local Window = OrionLib:MakeWindow({Name = "Block Spawner", HidePremium = false, SaveConfig = true, ConfigFolder = "BlockSpawner"})

local Tab = Window:MakeTab({Name = "Main", Icon = "rbxassetid://4483345998", PremiumOnly = false})

local spawnedParts = {}

Tab:AddButton({
    Name = "Spawn Part",
    Callback = function()
        local part = Instance.new("Part")
        part.Anchored = true
        part.Size = Vector3.new(4, 1, 2)
        part.Position = Vector3.new(0, 10, 0)
        part.Parent = workspace
        table.insert(spawnedParts, part)
    end
})

Tab:AddColorpicker({
    Name = "Change Color of All Parts",
    Default = Color3.fromRGB(255, 255, 255),
    Callback = function(Value)
        for _, part in ipairs(spawnedParts) do
            part.Color = Value
        end
    end
})

OrionLib:Init()s