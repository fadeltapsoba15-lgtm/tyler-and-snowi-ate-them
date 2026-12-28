-- Script 6 — Show the jumpscare
Where to put it: Inside JumpscareGui. Hover over JumpscareGui, click +, pick LocalScript (not Script!), delete what is inside, and paste this:
-- JUMPSCARE! Shows the giant face for about 1 second.
-- Put this in a LocalScript inside JumpscareGui.
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local event = ReplicatedStorage:WaitForChild("JumpscareEvent")

local gui = script.Parent
local face = gui:WaitForChild("Face")
local gulp = gui:WaitForChild("GulpText")
local sound = gui:WaitForChild("ScreamSound")

local showing = false
event.OnClientEvent:Connect(function()
    if showing then return end
    showing = true
    face.Visible = true
    gulp.Visible = true
    sound:Play()
    -- Shake the face around, really fast!
    for i = 1, 10 do
        face.Position = UDim2.new(0, math.random(-20, 20), 0, math.random(-20, 20))
        task.wait(0.08)
    end
    face.Position = UDim2.new(0, 0, 0, 0)
    face.Visible = false
    gulp.Visible = false
    showing = false
end)
