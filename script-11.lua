-- Script 11 — The buttons on the screen
Where to put it: Inside ModeGui. Hover over ModeGui, click +, pick LocalScript, delete what is inside, and paste this:
-- The SOLO / MULTIPLAYER / FRIENDS ONLY buttons.
-- Put this LocalScript inside ModeGui.
local Players = game:GetService("Players")
local player = Players.LocalPlayer
local gui = script.Parent
local frame = gui:WaitForChild("Frame")
local modeEvent = game:GetService("ReplicatedStorage"):WaitForChild("ModeEvent")
-- If we already picked SOLO or FRIENDS ONLY and teleported here,
-- do not show the buttons again. Just step on START!
local joinData = player:GetJoinData()
local data = joinData and joinData.TeleportData
if type(data) == "table" and (data.Mode == "Solo" or data.Mode == "FriendsOnly") then
<w:t>frame.Visible = false
else
<w:t>frame.Visible = true
end
local function pick(mode)
<w:t>frame.Visible = false
<w:t>modeEvent:FireServer(mode)
end
frame:WaitForChild("SoloButton").MouseButton1Click:Connect(function()
<w:t>pick("Solo")
end)
frame:WaitForChild("MultiplayerButton").MouseButton1Click:Connect(function()
<w:t>pick("Multiplayer")
end)
frame:WaitForChild("FriendsOnlyButton").MouseButton1Click:Connect(function()
<w:t>pick("FriendsOnly")
end)
How it works: SOLO and FRIENDS ONLY teleport the player to a private copy of the game, then they step on the green START pad like normal. MULTIPLAYER keeps the player in the server with everyone else, then they step on START together. In FRIENDS ONLY, the game checks every player who joins: if they are not the owner and not the owner's Roblox friend, they cannot stay — people who are not their friends cannot join!
Grown-up note: TeleportService only works in the PUBLISHED game, not when you press Play in Roblox Studio to test. So publish the game first (with a grown-up), then test SOLO, MULTIPLAYER, and FRIENDS ONLY in the real game. Never share a private server link or code with people you do not know.
Test it: join the published game. You should see the three buttons in the lobby: blue SOLO, orange MULTIPLAYER, purple FRIENDS ONLY. Pick one, then step on START and find the 5 cameras. GULP!
The Lobby
