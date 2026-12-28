-- Script 7 — Tyler and Snowi jumpscare you and make you leave (not banned!)
Where to put it: Inside Monster AND inside Monster2 — put the same Script in both. Hover over Monster, click +, pick Script, paste this, then do the same in Monster2:
-- When this monster catches a player: jumpscare them, then they LEAVE the server. NOT banned — they can join again!
-- Put this Script in BOTH Monster and Monster2.
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local event = ReplicatedStorage:WaitForChild("JumpscareEvent")

local monster = script.Parent
local root = monster:WaitForChild("HumanoidRootPart")

local canScare = true
root.Touched:Connect(function(hit)
    local player = game.Players:GetPlayerFromCharacter(hit.Parent)
    if player and canScare then
        canScare = false
        event:FireClient(player) -- show the jumpscare first!
        task.wait(1.2) -- wait so they SEE and HEAR the jumpscare
        player:Kick("Tyler and Snowi ate you! GULP! You can join again and try again.") -- leave the server, NOT a ban
        task.wait(2) -- wait before scaring again
        canScare = true
    end
end)

Important, Fadel: add this warning to your game description so players know before they play: "Warning: this game has a jumpscare! If Tyler or Snowi catches you, you leave the server — but you are not banned, you can join again!" And keep the ScreamSound Volume at 0.5, not too loud.
Test it: press Play, walk up to Tyler or Snowi, and let them catch you. BOO! Giant shaking face, loud GULP, then you leave the server and see the message: Tyler and Snowi ate you! Press Play to join again — you are not banned! If the face does not show, check the names are exactly JumpscareEvent, JumpscareGui, Face, GulpText, and ScreamSound — spelling counts!
UPDATE: Jumpscare Makes Them Leave (Not Banned)
Fadel, you said it perfect: make them leave the server, not ban them. So this is the new rule, and it replaces the old pop-back-to-the-start ending for the jumpscare: Tyler or Snowi catches you, the giant GULP jumpscare shows for about 1 second, then you leave the server and see: "Tyler and Snowi ate you! GULP! You can join again and try again."
Leave is NOT banned. Banned would mean you can never come back. Leave just means out of this server for now — press Play again and you join again right away. Script 7 above already does this: it shows the jumpscare, waits 1.2 seconds so you see and hear it, then uses player:Kick(...) to make that one player leave.

NEW: Lobby
You asked for a lobby, Fadel — great idea! The lobby is the safe starting room. Players spawn there, wait there, read the rules, and step on the Play pad when they are ready to go into the scary mansion. Tyler and Snowi can NOT get into the lobby. The lobby is safe. No jumpscares in the lobby!
Build it like this:
1. Build the lobby far away from the mansion, or high up in the sky, so the monsters cannot walk there. Make a floor, 4 walls, and a roof if you want. Make it bright and friendly — the opposite of the dark mansion!
2. The spawn: move your SpawnLocation into the lobby floor and rename it exactly LobbySpawn. Keep only this one spawn, so every player starts in the lobby. If they leave and join again, they start back in the safe lobby.
3. Big title sign: make a big flat Part on the wall. Hover over it, click +, pick SurfaceGui, then hover over SurfaceGui, click +, pick TextLabel. Set the TextLabel Text to: Tyler and Snowi Ate Them. Make the words BIG so everyone sees your game name first!
4. Rules sign: make another sign the same way, with this text: Find 5 cameras! Don't let Tyler and Snowi catch you! Warning: jumpscare! If they catch you, you leave — but you can join again!
5. Show the 2 monsters BIG in the lobby: players must see BOTH monsters before they play, so they know who will chase them! Put Tyler the yellow dog on ONE side of the title sign and the StartPad, and Snowi the white fox (black heart on her cheek, red scarf) on the OTHER side. Two ways to do it: (a) Statues — copy your Monster and Monster2 models, put one copy on each side, Anchor every part so they do not move or fall, and DELETE the chase and jumpscare scripts inside the statue copies so they do NOT move or chase anyone in the lobby; or (b) Big pictures — put a big flat Part on the wall on each side, hover over it, click +, pick Decal, and put Tyler's picture on one side and Snowi's picture on the other. Make them BIG and clear! Under Tyler put a name sign that says TYLER, and under Snowi put a name sign that says SNOWI (a sign is a Part + SurfaceGui + TextLabel, just like the title sign). The real Tyler and Snowi stay in the mansion — the lobby monsters are just for looking, so the lobby stays safe.
6. MansionStart: inside the mansion, at the front door where players should start the scary part, put a Part and name it exactly MansionStart. Set Anchored ticked, CanCollide UNTICKED, and Transparency to 1 so it is invisible.
7. StartPad: in the lobby, make a glowing green Part on the floor and name it exactly StartPad. You can put a sign over it that says: Step here to PLAY!
