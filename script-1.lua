-- Script 1 — Count the cameras
Where to put it: ServerScriptService
-- Put a NumberValue named CamerasFound in ServerScriptService first:
-- hover ServerScriptService, click +, pick NumberValue, name it CamerasFound.
local found = game.ServerScriptService:WaitForChild("CamerasFound")

for _, cam in pairs(workspace:GetChildren()) do
    if string.sub(cam.Name, 1, 6) == "Camera" then
        local part = cam.PrimaryPart or cam:FindFirstChildWhichIsA("BasePart")
        if part then
            part.Touched:Connect(function(hit)
                local player = game.Players:GetPlayerFromCharacter(hit.Parent)
                if player and cam.Parent == workspace then
                    cam.Parent = nil -- camera collected!
                    found.Value = found.Value + 1
                    print(player.Name .. " found a camera! Total: " .. found.Value)
                end
            end)
        end
    end
end
