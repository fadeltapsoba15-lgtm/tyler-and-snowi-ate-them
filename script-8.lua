-- Script 8 — The StartPad teleports you into the mansion
Where to put it: Inside StartPad. Hover over StartPad, click +, pick Script, delete what is inside, and paste this:

-- Step on StartPad in the safe lobby -> teleport into the mansion!
-- Put this Script inside StartPad.
local pad = script.Parent
local mansionStart = workspace:WaitForChild("MansionStart")

local teleporting = {}
pad.Touched:Connect(function(hit)
    local character = hit.Parent
    local player = game.Players:GetPlayerFromCharacter(character)
    if player and character:FindFirstChild("HumanoidRootPart") and not teleporting[player] then
        teleporting[player] = true
        character:PivotTo(mansionStart.CFrame + Vector3.new(0, 3, 0))
        task.wait(2)
        teleporting[player] = nil
    end
end)

Test it: press Play. You should spawn in the bright safe lobby, see your big Tyler and Snowi Ate Them sign and the rules, then step on the green StartPad — WHOOSH, you are in the mansion. Good luck finding the 5 cameras... and do not let Tyler and Snowi catch you, or GULP, you leave and have to join again!
NEW: PATH Subway, New Jersey Transit 25 Bus, and White Toyota Camry Car to the Haunted House in Middle Manhattan

Update: it is the PATH! The horror game takes place in Manhattan, New York City, and the haunted house is in Middle Manhattan (Midtown Manhattan). Now players get to CHOOSE how to go to the haunted house! Under the lobby there is a spooky underground PATH station, and in the lobby there is a New Jersey Transit 25 bus going to Newark PATH Station, at a bus terminal like your photo: a gray building with red-brown canopy roofs and a clock tower with red stripes. Do not put a company label on the bus — only the destination sign that says "25 NEWARK PATH STATION". Ride the PATH through the dark tunnel under Manhattan, or ride the New Jersey Transit 25 bus going to Newark PATH Station — both go to the same haunted house entrance in Middle Manhattan (MansionStart). Make the PATH look like your photo: a blue front with white PATH letters and silver cars. The green StartPad still works too if they want to go fast.

Step 1: Build the PATH Subway Station under the lobby in Manhattan, New York City
1. In the lobby, make stairs going DOWN (lots of flat Parts like steps) to an underground station. At the top of the stairs, make a sign: a Part with a SurfaceGui and a TextLabel that says "PATH TO THE HAUNTED HOUSE IN MIDDLE MANHATTAN", with an arrow pointing down. At the bottom, build a platform (a long flat Part) next to the tracks where players wait.
2. Build a straight underground tunnel from the station under the lobby all the way to a little station at the haunted house in Middle Manhattan, New York City: dark Parts for the tunnel walls and ceiling, and straight tracks on the tunnel floor (two long thin Parts for the rails, and lots of small Parts across them like track wood). Make the tunnel STRAIGHT — no turns. Straight is much easier and the PATH subway will not get stuck. Optional spooky idea: put small glowing Parts / PointLights on the tunnel walls so the tunnel lights flicker as you ride past.
3. Build the PATH subway car out of Parts, like your photo — blue front with white PATH letters, silver cars behind it, sitting on the tracks at the platform, with the front pointing through the tunnel at the haunted house:
   - A long flat Part for the bottom. Name it PATHBase.
   - Silver box Parts for the PATH subway cars, with a BLUE front Part with big white PATH letters on it (like your photo), lighter Parts in a row for the windows, and sliding-door Parts on the side next to the platform (two flat Parts that look like doors that slide open). Put a big front window and two round headlights at the front.
   - Round cylinder Parts for the wheels.
   - Put 2 to 4 Seat parts inside the PATH subway car. Name every seat PATHSeat (yes, they can all have the same name).
   - Put Tyler's picture on one side of the PATH subway car and Snowi's picture on the other side: flat Part + Decal on each side, using your own Tyler and Snowi picture. Under the pictures, a sign that says "DING DING... GULP! Next stop: Haunted House!"
   - Select all the PATH subway Parts, group them (Ctrl + G), and name the Model PATH. Put the PATH Model in Workspace.
   - IMPORTANT: select every Part in the PATH and turn ON Anchored. Then select the PATH Model and set its PrimaryPart to PATHBase (in Properties).
4. Make a small glowing Part on the platform next to the PATH subway. Name it PATHStart, put it in Workspace, Anchor it, and add a sign over it: "Step here to start the PATH subway!" (Players go down the stairs and sit in the PATH subway first, then a friend steps on the pad — or just sitting starts the ride too. DING DING, doors closing!)
5. At the haunted house end of the tunnel in Middle Manhattan, build a little haunted house station platform, and make an invisible Part where the PATH subway should stop, near MansionStart but not inside a wall. Name it PATHStop, put it in Workspace, Anchor it, and set Transparency to 1 and CanCollide OFF. When the PATH subway arrives: DING! Doors open, everybody gets off at the haunted house.

Step 2: Build the New Jersey Transit 25 Bus Terminal in the lobby
1. Build the bus terminal like your photo: a gray building with red-brown canopy roofs over the bus bays and a tall clock tower with red stripes and a round clock. Make a sign that says "Haunted House Bus - No Turning Back!"
2. Build a straight road from the lobby to the haunted house: one long flat dark Part, with small white Parts down the middle like road lines. Keep it STRAIGHT.
3. Build the New Jersey Transit 25 bus out of Parts on the road at the bus terminal, front pointing at the haunted house. Make it white with blue and orange stripes, with no company label on the bus. Put a destination sign on the front that says "25 NEWARK PATH STATION" — it is the 25 bus going to Newark PATH Station:
   - A long flat Part for the bottom. Name it BusBase.
   - A big white box Part for the bus body with blue and orange stripe Parts, lighter Parts for windows, 4 round cylinder Parts for wheels. No company label on the bus — only the destination sign "25 NEWARK PATH STATION".
   - Put 2 to 4 Seat parts inside the bus. Name every seat BusSeat.
   - Put Tyler's picture on one side of the bus and Snowi's picture on the other side (flat Part + Decal), with a sign: "Haunted House Bus - No Turning Back!"
   - Group all the bus Parts (Ctrl + G), name the Model Bus, and put it in Workspace.
   - IMPORTANT: Anchor every Part in the Bus, and set the Bus Model's PrimaryPart to BusBase.
4. Make a small glowing Part next to the bus. Name it BusStart, put it in Workspace, Anchor it, sign: "Step here to start the bus!"
5. At the haunted house end of the road, make an invisible Part where the bus should stop, near MansionStart. Name it BusStop, Anchor it, Transparency 1, CanCollide OFF.

Step 3 (optional spooky sounds): In the Toolbox, search Audio for a PATH subway ding / door chime and a bus horn. A grown-up listens first. Put the ding Sound inside the PATH Model and name it Ding — it plays when the PATH subway starts and when the doors open at the haunted house. Put the horn Sound inside the Bus Model and name it Horn. Keep Volume at 0.5, not too loud. If you skip sounds, the script still works.
