-- Script 2 — BOTH monsters chase you (and just send you back)
Where to put it: Inside Monster AND inside Monster2 — put the same script in both
-- This monster walks to the nearest player. Put this in BOTH monsters.
-- If it touches you, you pop back to the start. No damage!
local monster = script.Parent
local root = monster:WaitForChild("HumanoidRootPart")
local humanoid = monster:WaitForChild("Humanoid")
humanoid.WalkSpeed = 10 -- slower than a player, so you can escape!

while true do
    local nearest, best = nil, 9999
    for _, player in pairs(game.Players:GetPlayers()) do
        if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
            local d = (player.Character.HumanoidRootPart.Position - root.Position).Magnitude
            if d < best then best = d; nearest = player.Character.HumanoidRootPart end
        end
    end
    if nearest then humanoid:MoveTo(nearest.Position) end
    task.wait(0.5)
end
