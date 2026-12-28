-- Script 4 — The exit opens after 5 cameras
Where to put it: ServerScriptService (a second Script there)
-- When CamerasFound reaches 5, the ExitDoor slides open.
local found = game.ServerScriptService:WaitForChild("CamerasFound")
local door = workspace:WaitForChild("ExitDoor")

found.Changed:Connect(function(newValue)
    if newValue >= 5 then
        door.CanCollide = false
        door.Transparency = 0.7
        print("All 5 cameras found! The exit is OPEN — run!")
    end
end)
Want flickering lights too? Make a PointLight in the Filming Room, name a Script inside it Flicker, and try this tiny one:
Bonus — Flickering light
Where to put it: Inside a PointLight in the Filming Room
-- The light flickers like a spooky movie!
local light = script.Parent
while true do
    light.Enabled = true
    task.wait(math.random(2, 5))
    light.Enabled = false
    task.wait(0.2)
end
Test it, then publish it
1. Press the big Play button in Roblox Studio.
2. Walk into Camera1. Look at the Output window — it should say a camera was found.
3. Find all 5 cameras in your test and check the ExitDoor opens.
4. Let Monster 1, Tyler the yellow dog, touch you, then let Monster 2, Snowi the white fox, touch you. Each time you should pop back to the SpawnLocation, not lose health.
5. If something does not work, fix ONE thing, then press Play again. That is what real game makers do.
6. Publish: File, then Publish to Roblox As. Name it Tyler and Snowi Ate Them. Ask a grown-up to help you pick the settings before you share it with anyone.
Write this in your game description so players know the rules: "Find 5 cameras in the dark mansion in Middle Manhattan, New York City. Hide from the two monsters, Tyler the yellow dog and Snowi the white fox. Get all 5 and the garden gate opens. A fan-made game for fun!"
Make it even more yours
Give Snowi the white fox a second scarf color for a harder night — but keep her black heart-shaped nose, so players know it is her!
Hide a golden candy in a super secret spot, just for fun. It does not open anything.
Add your own silly sign in the Filming Room that says filming is starting.
Make a second, harder night: both monsters walk a tiny bit faster (change WalkSpeed from 10 to 12 in Script 2, in Monster and in Monster2).
Great job — you thought of the name, the monsters, and the whole idea, and you picked exactly how the monsters look with your photo. Now go build it, one step at a time. Moose is cheering for you!
NEW: Tyler and Snowi Scary Talk
You asked for it, Fadel — now Tyler and Snowi TALK in your game! Scary talk bubbles pop up above their heads while they chase you through the dark mansion. Spooky... but nobody gets hurt. If they tag you, you still just pop back to the start.
When they talk:
- While chasing you: a random scary line pops up above Tyler or Snowi every few seconds.
- When you grab a camera: Snowi says a scary line right away.
- When the garden gate opens: Tyler says a scary line — time to RUN!
Tyler the yellow dog says:
- "I can smell you..."
- "Come out, come out, wherever you are..."
- "GULP... found you!"
- "I hear your footsteps..."
- "You can run, but you can't hide from Tyler!"
Snowi the white fox says:
- "Hehehe... I see you..."
- "You can't hide forever..."
- "The cameras won't save you..."
- "Shhh... I'm right behind you..."
- "Five cameras? You'll never find them all..."
