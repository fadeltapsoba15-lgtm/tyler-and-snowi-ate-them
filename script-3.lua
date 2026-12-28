-- Script 3 — Tag! Back to the start
Where to put it: Inside Monster AND inside Monster2 (a second Script in each one)
-- When either monster touches a player, send that player back to spawn.
local monster = script.Parent
local root = monster:WaitForChild("HumanoidRootPart")
local spawnPoint = workspace:WaitForChild("SpawnLocation")

root.Touched:Connect(function(hit)
    local character = hit.Parent
    local playerRoot = character and character:FindFirstChild("HumanoidRootPart")
    if playerRoot then
        playerRoot.CFrame = spawnPoint.CFrame + Vector3.new(0, 3, 0)
        print("GULP! The monster tagged " .. character.Name .. "!")
    end
end)
