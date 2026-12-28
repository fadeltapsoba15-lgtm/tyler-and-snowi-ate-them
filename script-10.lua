-- Script 10 — The mode buttons work (SOLO, MULTIPLAYER, FRIENDS ONLY)
Where to put it: ServerScriptService. Hover over ServerScriptService, click +, pick Script, name it ModeScript, delete what is inside, and paste this:
-- SOLO / MULTIPLAYER / FRIENDS ONLY chooser.
-- Put this Script in ServerScriptService and name it ModeScript.
local TeleportService = game:GetService("TeleportService")
local Players = game:GetService("Players")
local modeEvent = game:GetService("ReplicatedStorage"):WaitForChild("ModeEvent")
local busy = {}
-- FRIENDS ONLY check: when someone joins a friends-only game,
-- only the owner and the owner's Roblox friends may stay.
Players.PlayerAdded:Connect(function(player)
<w:t>local joinData = player:GetJoinData()
<w:t>local data = joinData and joinData.TeleportData
<w:t>if type(data) == "table" and data.Mode == "FriendsOnly" and data.OwnerId then
<w:tab/><w:t>if player.UserId ~= data.OwnerId then
<w:tab/><w:tab/><w:t>local ok, isFriend = pcall(function()
<w:tab/><w:tab/><w:tab/><w:t>return player:IsFriendsWithAsync(data.OwnerId)
<w:tab/><w:tab/><w:t>end)
<w:tab/><w:tab/><w:t>if not ok or not isFriend then
<w:tab/><w:tab/><w:tab/><w:t>player:Kick("This game is FRIENDS ONLY. Only the owner's Roblox friends can join!")
<w:tab/><w:tab/><w:t>end
<w:tab/><w:t>end
<w:t>end
end)
modeEvent.OnServerEvent:Connect(function(player, mode)
<w:t>if busy[player] then return end
<w:t>if mode == "Multiplayer" then
<w:tab/><w:t>-- Stay in this server and play with everyone here.
<w:tab/><w:t>-- The button script hides the buttons. Step on START to play!
<w:tab/><w:t>return
<w:t>end
<w:t>if mode ~= "Solo" and mode ~= "FriendsOnly" then return end
<w:t>busy[player] = true
<w:t>-- Make a private copy of the game (a reserved server).
<w:t>local ok, accessCode = pcall(function()
<w:tab/><w:t>return TeleportService:ReserveServer(game.PlaceId)
<w:t>end)
<w:t>if ok and accessCode then
<w:tab/><w:t>local data = {Mode = mode, OwnerId = player.UserId}
<w:tab/><w:t>local teleportOk = pcall(function()
<w:tab/><w:tab/><w:t>TeleportService:TeleportToPrivateServer(game.PlaceId, accessCode, {player}, nil, data)
<w:tab/><w:t>end)
<w:tab/><w:t>if not teleportOk then
<w:tab/><w:tab/><w:t>busy[player] = nil
<w:tab/><w:t>end
<w:t>else
<w:tab/><w:t>busy[player] = nil
<w:t>end
end)
