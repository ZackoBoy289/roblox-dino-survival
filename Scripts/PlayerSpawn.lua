-- PlayerSpawn.lua

local Players = game:GetService("Players")
local SpawnPoints = game:GetService("Workspace"):WaitForChild("SpawnPoints")

local function onPlayerAdded(player)
    -- Set player team and other initialization settings here
    player.Team = game.Teams.Survivor
    
    -- Set spawn point for player
    local spawnLocation = SpawnPoints:GetChildren()[math.random(1, #SpawnPoints:GetChildren())]
    player:LoadCharacter()  -- Load player character
    player.Character:MoveTo(spawnLocation.Position)  -- Move character to spawn point
end

-- Connect the PlayerAdded event
Players.PlayerAdded:Connect(onPlayerAdded)

-- Initialize existing players if server has already started (for testing in studio)
for _, player in ipairs(Players:GetPlayers()) do
    onPlayerAdded(player)
end
