-- Step 4: Script 9 — the ride script
In ServerScriptService, insert a Script, name it RideScript, and paste this:

local Players = game:GetService("Players")

local mansionStart = workspace:WaitForChild("MansionStart")

local vehicles = {
<w:t>{model = workspace:WaitForChild("PATH"), seatName = "PATHSeat", stop = workspace:WaitForChild("PATHStop"), pad = workspace:FindFirstChild("PATHStart"), soundName = "Ding", moving = false},
<w:t>{model = workspace:WaitForChild("Bus"), seatName = "BusSeat", stop = workspace:WaitForChild("BusStop"), pad = workspace:FindFirstChild("BusStart"), soundName = "Horn", moving = false},
}

local function getRiders(info)
<w:t>local riders = {}
<w:t>for _, part in ipairs(info.model:GetDescendants()) do
<w:tab/><w:t>if part:IsA("Seat") and part.Name == info.seatName and part.Occupant then
<w:tab/><w:tab/><w:t>local character = part.Occupant.Parent
<w:tab/><w:tab/><w:t>local player = Players:GetPlayerFromCharacter(character)
<w:tab/><w:tab/><w:t>if player then
<w:tab/><w:tab/><w:tab/><w:t>table.insert(riders, {player = player, character = character, humanoid = part.Occupant})
<w:tab/><w:tab/><w:t>end
<w:tab/><w:t>end
<w:t>end
<w:t>return riders
end

local function moveVehicle(info, fromCFrame, toCFrame, speed)
<w:t>local distance = (toCFrame.Position - fromCFrame.Position).Magnitude
<w:t>local duration = math.max(3, distance / speed)
<w:t>local startTime = os.clock()
<w:t>while true do
<w:tab/><w:t>local alpha = math.min(1, (os.clock() - startTime) / duration)
<w:tab/><w:t>info.model:PivotTo(fromCFrame:Lerp(toCFrame, alpha))
<w:tab/><w:t>if alpha >= 1 then
<w:tab/><w:tab/><w:t>break
<w:tab/><w:t>end
<w:tab/><w:t>task.wait()
<w:t>end
end

local function startRide(info)
<w:t>if info.moving then
<w:tab/><w:t>return
<w:t>end
<w:t>info.moving = true
<w:t>task.wait(3) -- wait 3 seconds so friends can sit down too
<w:t>if #getRiders(info) == 0 then
<w:tab/><w:t>info.moving = false
<w:tab/><w:t>return
<w:t>end
<w:t>local sound = info.model:FindFirstChild(info.soundName)
<w:t>if sound and sound:IsA("Sound") then
<w:tab/><w:t>sound:Play()
<w:t>end
<w:t>local homeCFrame = info.model:GetPivot()
<w:t>local stopPosition = info.stop.Position
<w:t>local endCFrame = CFrame.new(stopPosition.X, homeCFrame.Position.Y, stopPosition.Z) * (homeCFrame - homeCFrame.Position)
<w:t>moveVehicle(info, homeCFrame, endCFrame, 25) -- ride to the haunted house
<w:t>task.wait(2) -- everybody look, we are here!
<w:t>for _, rider in ipairs(getRiders(info)) do
<w:tab/><w:t>rider.humanoid.Sit = false
<w:tab/><w:t>task.wait(0.1)
<w:tab/><w:t>if rider.character and rider.character.Parent then
<w:tab/><w:tab/><w:t>rider.character:PivotTo(mansionStart.CFrame + Vector3.new(0, 3, 0))
<w:tab/><w:t>end
<w:t>end
<w:t>task.wait(1)
<w:t>moveVehicle(info, endCFrame, homeCFrame, 40) -- empty vehicle goes back to the lobby
<w:t>info.moving = false
end

for _, info in ipairs(vehicles) do
<w:t>for _, part in ipairs(info.model:GetDescendants()) do
<w:tab/><w:t>if part:IsA("Seat") and part.Name == info.seatName then
<w:tab/><w:tab/><w:t>part:GetPropertyChangedSignal("Occupant"):Connect(function()
<w:tab/><w:tab/><w:tab/><w:t>if part.Occupant then
<w:tab/><w:tab/><w:tab/><w:tab/><w:t>task.spawn(startRide, info)
<w:tab/><w:tab/><w:tab/><w:t>end
<w:tab/><w:tab/><w:t>end)
<w:tab/><w:t>end
<w:t>end
<w:t>if info.pad then
<w:tab/><w:t>info.pad.Touched:Connect(function(hit)
<w:tab/><w:tab/><w:t>if Players:GetPlayerFromCharacter(hit.Parent) then
<w:tab/><w:tab/><w:tab/><w:t>task.spawn(startRide, info)
<w:tab/><w:tab/><w:t>end
<w:tab/><w:t>end)
<w:t>end
end

How the ride works: go down the stairs to the PATH subway station and sit on a PATHSeat, or sit on a BusSeat in the lobby (or step on PATHStart / BusStart after sitting). Wait 3 seconds for friends. DING DING... GULP! The PATH subway rides through the dark tunnel (or the bus rides on the road) in a straight line to the haunted house, the doors open with a DING, everybody gets off at MansionStart, and the empty PATH subway/bus goes back ready for the next players. The real Tyler and Snowi monsters stay in the haunted house — the pictures on the PATH subway and bus are just pictures.

If the moving ride is too hard to build: easy version — skip the vehicle Models and make PATHStart and BusStart pads (PATHStart down in the station) that play a ding/horn sound and teleport you to MansionStart, like the StartPad script. It still feels like choosing the PATH subway or the bus!

Test it: press Play. You spawn in the lobby. Go down the stairs, sit in the PATH subway — after 3 seconds it should ride through the tunnel to the haunted house and put you at MansionStart, then the empty PATH subway goes back by itself. Join again and ride the bus the same way. If a vehicle does not move, check the spelling: PATH, PATHSeat, PATHStop, PATHStart, PATHBase, Bus, BusSeat, BusStop, BusStart, MansionStart — and check every vehicle Part is Anchored and PrimaryPart is set.

AND A WHITE TOYOTA CAMRY CAR!!!

Third choice! Players can also ride the white Toyota Camry car to the haunted house in Middle Manhattan. PATH subway, New Jersey Transit 25 bus going to Newark PATH Station, or white Toyota Camry car — all three go to the same haunted house entrance (MansionStart).

Step 5: Build the White Toyota Camry Car in the lobby
1. Make a sign that says "Haunted House White Toyota Camry".
2. Build a straight road lane for the car from the lobby to the haunted house, next to the bus road: one long flat dark Part with small white Parts down the middle. Keep it STRAIGHT.
3. Build the white Toyota Camry car out of Parts on its road, front pointing at the haunted house. Make it a white Toyota Camry, smaller than the bus:
   - A flat Part for the bottom. Name it CarBase.
   - A white box Part for the Toyota Camry body, a smaller box Part on top for the cabin, lighter Parts for windows, and 4 round cylinder Parts for wheels.
   - Put 2 to 4 Seat parts inside the car. Name every seat CarSeat.
   - Put Tyler's picture on one side of the car and Snowi's picture on the other side (flat Part + Decal, using your own Tyler and Snowi picture), with a sign: "Haunted House White Toyota Camry".
   - Group all the car Parts (Ctrl + G), name the Model Car, and put it in Workspace.
   - IMPORTANT: Anchor every Part in the Car, and set the Car Model's PrimaryPart to CarBase.
4. Make a small glowing Part next to the car. Name it CarStart, put it in Workspace, Anchor it, sign: "Step here to start the car!"
5. At the haunted house end of the car road, make an invisible Part where the car should stop, near MansionStart but not inside a wall. Name it CarStop, Anchor it, Transparency 1, CanCollide OFF.
6. Optional: Toolbox Audio car horn (a grown-up listens first), put the Sound inside the Car Model, name it CarHorn, Volume 0.5.

Step 6: Add the Car to Script 9
Open RideScript in ServerScriptService. In the vehicles list at the top, add this one line under the Bus line:

<w:t>{model = workspace:WaitForChild("Car"), seatName = "CarSeat", stop = workspace:WaitForChild("CarStop"), pad = workspace:FindFirstChild("CarStart"), soundName = "CarHorn", moving = false},

That is all — the same script now drives the PATH subway, the New Jersey Transit 25 bus, AND the white Toyota Camry Car. Sit on a CarSeat (or step on CarStart after sitting), wait 3 seconds for friends, BEEP BEEP... GULP! The white Toyota Camry rides to the haunted house, everybody gets off at MansionStart, and the empty white Toyota Camry drives back to the lobby.

Test the white Toyota Camry car: press Play, sit in the white Toyota Camry, and check it rides to the haunted house and comes back by itself. If it does not move, check the spelling: Car, CarSeat, CarStop, CarStart, CarBase — and check every car Part is Anchored and PrimaryPart is CarBase.

NEW: Choose SOLO, MULTIPLAYER, or FRIENDS ONLY
Fadel, now players get to CHOOSE how they want to play! When a player joins, they start in the safe lobby and pick one of three big buttons BEFORE they step on the green START pad:
SOLO (blue button) — just you, all alone in your own copy of the game. Nobody else can join your solo game. Brave!
MULTIPLAYER (orange button) — play together with the other players in the server. Team up to find the 5 cameras!
FRIENDS ONLY (purple button) — only YOUR Roblox friends can join your game. People who are not your friends cannot join. It is a private game just for you and your friends!
Step 1: Build the three buttons
1. In Explorer, hover over StarterGui, click +, and pick ScreenGui. Name it exactly ModeGui.
2. Hover over ModeGui, click +, and pick Frame. Make the Frame big and put it in the middle of the screen. This is the choose box players see in the lobby.
3. Hover over the Frame, click +, and pick TextLabel. Set its Text to: How do you want to play? Make the words BIG.
4. Hover over the Frame, click +, and pick TextButton. Name it exactly SoloButton. Set its Text to SOLO and its BackgroundColor3 to blue.
5. Make two more TextButtons in the Frame the same way: name one exactly MultiplayerButton, Text MULTIPLAYER, BackgroundColor3 orange; name the other exactly FriendsOnlyButton, Text FRIENDS ONLY, BackgroundColor3 purple. Make all three buttons big so they are easy to tap.
6. Hover over ReplicatedStorage, click +, and pick RemoteEvent. Name it exactly ModeEvent. This is how the buttons talk to the game.
