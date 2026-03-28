-- GameManager.lua - Core game server logic
local Players = game:GetService("Players")
local DinosaurData = require(script.Parent:WaitForChild("DinosaurData"))

local GameManager = {}
GameManager.ActiveDinosaurs = {}
GameManager.PlayerStats = {}
GameManager.MaxPlayers = 40

-- Initialize player stats
function GameManager:InitializePlayer(player)
    self.PlayerStats[player.UserId] = {
        hunger = 100,
        thirst = 100,
        health = 100,
        stamina = 100,
        dinosaur = nil,
        position = Vector3.new(0, 0, 0)
    }
end

-- Spawn a dinosaur at random location
function GameManager:SpawnDinosaur()
    if #self.ActiveDinosaurs >= 100 then return end -- Limit dinosaurs for performance
    
    local randomDino = DinosaurData[math.random(1, #DinosaurData)]
    local spawnPos = Vector3.new(math.random(-500, 500), 50, math.random(-500, 500))
    
    local dinosaur = {
        name = randomDino.name,
        health = randomDino.health,
        maxHealth = randomDino.health,
        speed = randomDino.speed,
        damage = randomDino.damage,
        position = spawnPos,
        behavior = randomDino.behavior_type,
        targetPlayer = nil
    }
    
    table.insert(self.ActiveDinosaurs, dinosaur)
end

-- Update player stats (hunger, thirst, etc)
function GameManager:UpdatePlayerStats()
    for userId, stats in pairs(self.PlayerStats) do
        stats.hunger = math.max(0, stats.hunger - 0.1)
        stats.thirst = math.max(0, stats.thirst - 0.15)
        
        if stats.hunger <= 0 or stats.thirst <= 0 then
            stats.health = math.max(0, stats.health - 1)
        end
    end
end

-- Main game loop
while true do
    GameManager:UpdatePlayerStats()
    
    -- Spawn dinosaurs periodically
    if #GameManager.ActiveDinosaurs < 50 then
        GameManager:SpawnDinosaur()
    end
    
    wait(1)
end

return GameManager