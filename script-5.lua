-- Script 5 — Tyler and Snowi scary talk
Where to put it: StarterPlayer, then StarterPlayerScripts. Hover over StarterPlayerScripts, click the + button, pick LocalScript (not Script!), delete what is inside, and paste this code in. One LocalScript makes BOTH monsters talk. You can change any words inside the "quotes" to make your own scary lines!
If no bubbles show up: in the Explorer, open TextChatService, click BubbleChatConfiguration, and make sure Enabled is ticked in Properties.
-- Tyler and Snowi SCARY TALK!
-- Put this in a LocalScript in StarterPlayerScripts.
local TextChatService = game:GetService("TextChatService")

local tyler = workspace:WaitForChild("Monster") -- Tyler the yellow dog
local snowi = workspace:WaitForChild("Monster2") -- Snowi the white fox

-- The bubble pops up above the head.
-- If there is no part named Head, it uses HumanoidRootPart.
local function headOf(monster)
    return monster:FindFirstChild("Head") or monster:WaitForChild("HumanoidRootPart")
end
local tylerHead = headOf(tyler)
local snowiHead = headOf(snowi)

-- Change the words inside the "quotes" to make your own lines!
local tylerLines = {
    "I can smell you...",
    "Come out, come out, wherever you are...",
    "GULP... found you!",
    "I hear your footsteps...",
    "You can run, but you can't hide from Tyler!",
}
local snowiLines = {
    "Hehehe... I see you...",
    "You can't hide forever...",
    "The cameras won't save you...",
    "Shhh... I'm right behind you...",
    "Five cameras? You'll never find them all...",
}

local function say(head, lines)
    local line = lines[math.random(1, #lines)]
    TextChatService:DisplayBubble(head, line)
end

-- When a camera is grabbed, Snowi talks right away!
workspace.ChildRemoved:Connect(function(child)
    if string.sub(child.Name, 1, 6) == "Camera" then
        TextChatService:DisplayBubble(snowiHead, "One camera... but we're still coming!")
    end
end)

-- When the garden gate opens, Tyler talks. RUN!
local door = workspace:WaitForChild("ExitDoor")
door:GetPropertyChangedSignal("Transparency"):Connect(function()
    if door.Transparency > 0 then
        TextChatService:DisplayBubble(tylerHead, "The gate is open... RUN... if you can!")
    end
end)

-- While they chase you, Tyler or Snowi says a random scary line.
while true do
    task.wait(6) -- wait 6 seconds between lines
    if math.random(1, 2) == 1 then
        say(tylerHead, tylerLines)
    else
        say(snowiHead, snowiLines)
    end
end

Test it: press Play, wait a few seconds, and watch Tyler and Snowi. A scary bubble should pop up above one of their heads. Then grab a camera and listen for Snowi!
NEW: Really Scary Jumpscare
You asked for a jumpscare, Fadel — a REALLY scary one! When Tyler or Snowi catches you, a giant face fills your whole screen, it shakes, and a loud GULP sound plays for about 1 second. Then — GULP! — you LEAVE the server. Leave means you are out of this game for now, but you are NOT banned. Not banned means you can press Play again and join again right away and try again! Nobody gets hurt — it is just a big spooky BOO, then out you go!
Build it in 4 easy pieces:
Piece 1 — The jumpscare message
In the Explorer, hover over ReplicatedStorage, click +, pick RemoteEvent, and name it JumpscareEvent. That is it for Piece 1!
Piece 2 — The giant face screen
1. Hover over StarterGui, click +, pick ScreenGui, and name it JumpscareGui.
2. Click JumpscareGui. In Properties, tick IgnoreGuiInset, and set DisplayOrder to 10. This makes the face cover the WHOLE screen.
3. Hover over JumpscareGui, click +, pick ImageLabel, and name it Face.
4. Click Face. In Properties set: Size to {1, 0}, {1, 0} (that means full screen), BackgroundColor3 to black, Visible UNTICKED (so it hides until the jumpscare), and ScaleType to Crop.
5. Want Tyler's or Snowi's real face? Click Face, and in Properties paste a face picture ID into Image. You can swap the picture any time. No picture yet? That is okay — the black screen with giant GULP words is still super scary.
6. Hover over JumpscareGui, click +, pick TextLabel, and name it GulpText.
7. Click GulpText. In Properties set: Text to GULP!, Size to {1, 0}, {1, 0}, BackgroundTransparency to 1, TextScaled ticked, TextColor3 to red or white, ZIndex to 2, and Visible UNTICKED.
Piece 3 — The loud sound
1. Open the Toolbox, search Audio for scream or monster roar, and pick a spooky one. Ask a grown-up to listen with you first.
2. Drag the sound into JumpscareGui and name it ScreamSound.
3. Click ScreamSound and set Volume to 0.5. Loud is fun, but not TOO loud — protect your ears and your friends' ears!
Piece 4 — Two small scripts
