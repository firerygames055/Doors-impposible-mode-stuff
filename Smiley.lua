--- Load spawner
local Creator = loadstring(game:HttpGet("https://raw.githubusercontent.com/firerygames055/Reviving-doors-hardcore/refs/heads/main/Modified%20spawner.lua"))() 

-- Create entity
local entity = Creator.createEntity({
    CustomName = "Smiley",
    Model = "https://github.com/beanzjsjwj/doors-monsters-models/blob/main/Smiley.rbxm?raw=true",
    Speed = 40,
    DelayTime = 0,
    HeightOffset = 0,
    CanKill = true,
    KillRange = 20,
    BreakLights = false,
    BackwardsMovement = false,
    FlickerLights = {
        true,
        1,
    },
    Cycles = {
        Min = 5,
        Max = 5,
        WaitTime = 0.1,
    },
    CamShake = {
        true,
        {3.5, 20, 0.1, 1},
        100,
    },
    Jumpscare = {
        false,
        {
            Image1 = "rbxassetid://10483855823",
            Image2 = "rbxassetid://10483999903",
            Shake = true,
            Sound1 = {
                10483790459,
                { Volume = 0.5 },
            },
            Sound2 = {
                10483837590,
                { Volume = 0.5 },
            },
            Flashing = {
                true,
                Color3.fromRGB(0, 0, 255),
            },
            Tease = {
                true,
                Min = 4,
                Max = 4,
            },
        },
    },
    CustomDialog = {"Too bad"},
})

--- Advanced
entity.Debug.OnEntitySpawned = function()
    print("Entity has spawned")
    
    local smiley = workspace:FindFirstChild("Smiley")
    if smiley and smiley:FindFirstChild("SmileyNew") and smiley.SmileyNew:FindFirstChild("SpawnSound") then
        local spawnSound = smiley.SmileyNew.SpawnSound
        spawnSound.Volume = 10
        spawnSound.RollOffMinDistance = 50
        spawnSound.RollOffMaxDistance = 100000
        spawnSound:Play()
    end
end

entity.Debug.OnEntityDespawned = function()
    print("Entity has despawned")
end

entity.Debug.OnEntityStartMoving = function()
    print("Entity has started moving")
end

entity.Debug.OnEntityFinishedRebound = function()
    print("Entity has finished rebound")
    
    local smiley = workspace:FindFirstChild("Smiley")
    if smiley and smiley:FindFirstChild("SmileyNew") then
        local smileyNew = smiley.SmileyNew
        if smileyNew:FindFirstChild("SpawnSound") then
            local spawnSound = smileyNew.SpawnSound
            spawnSound.Volume = 10
            spawnSound.RollOffMinDistance = 50
            spawnSound.RollOffMaxDistance = 100000
            spawnSound:Play()
        end

        if smileyNew:FindFirstChild("Attachment") and smileyNew.Attachment:FindFirstChild("ParticleEmitter") then
            smileyNew.Attachment.ParticleEmitter.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.new(1, 0.47058823529, 0.47058823529)),
                ColorSequenceKeypoint.new(0.470588, Color3.new(1, 0.47058823529, 0.47058823529)),
                ColorSequenceKeypoint.new(1, Color3.new(1, 0.47058823529, 0.47058823529)),
            })
        end
    end
end

entity.Debug.OnEntityEnteredRoom = function(room)
    print("Entity has entered room:", room)
end

entity.Debug.OnLookAtEntity = function()
    print("Player has looked at entity")
end

entity.Debug.OnDeath = function()
    warn("Player has died.")
end

-- Run the created entity
Creator.runEntity(entity)
