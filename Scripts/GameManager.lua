-- GameManager.lua

local GameManager = {}

GameManager.players = {}
GameManager.gameState = "Initializing"

function GameManager:init()
    -- Initialize game settings and configuration here
    print("Game initialized")
    self.gameState = "WaitingForPlayers"
end

function GameManager:addPlayer(player)
    table.insert(self.players, player)
    print(player.Name .. " has joined the game.")
    if self.gameState == "WaitingForPlayers" and #self.players >= 2 then
        self:startGame()
    end
end

function GameManager:removePlayer(player)
    for i, p in ipairs(self.players) do
        if p == player then
            table.remove(self.players, i)
            print(player.Name .. " has left the game.")
            break
        end
    end
end

function GameManager:startGame()
    self.gameState = "GameInProgress"
    print("Game started with " .. #self.players .. " players.")
    -- Add logic to start the game and initialize gameplay mechanics
end

return GameManager
