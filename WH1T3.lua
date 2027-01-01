---Wait until room is changed because thats how it is in the OG script
game.ReplicatedStorage.GameData.LatestRoom.Changed:Wait()

--- Main WH1T3 script
local function wh1t3spawn()
    local _TweenService = game:GetService('TweenService')
    local v2 = TweenInfo.new(2)
    local sound = Instance.new("Sound")
    sound.SoundId = "rbxassetid://131489490"
    sound.Volume = 1
    sound.Parent = game.Workspace
    
    sound.TimePosition = 0.67
    sound:Play()

    local _ColorCorrectionEffect = Instance.new('ColorCorrectionEffect')
    _ColorCorrectionEffect.Parent = game.Lighting
    _ColorCorrectionEffect.Brightness = 0.05
    _ColorCorrectionEffect.Contrast = 0
    _ColorCorrectionEffect.Name = 'Jen'
    _ColorCorrectionEffect.Enabled = true
    _ColorCorrectionEffect.TintColor = Color3.fromRGB(255, 255, 255)
    _ColorCorrectionEffect.Saturation = 0

    local tween1 = _TweenService:Create(_ColorCorrectionEffect, v2, {
        Contrast = 1,
        Saturation = 1,
        TintColor = Color3.fromRGB(255, 0, 0),
    })
    tween1:Play()
    tween1.Completed:Wait() 

    local tween2 = _TweenService:Create(_ColorCorrectionEffect, v2, {
        Contrast = 0,
        Saturation = 0,
        TintColor = Color3.fromRGB(255, 255, 255),
        Brightness = 0,
    })
    tween2:Play()
    tween2.Completed:Wait() 
    
    _ColorCorrectionEffect:Destroy()
    if sound.TimeLength > 0 then
        sound.Ended:Wait()
    else
        task.wait(2)
    end
    
    sound:Destroy()
end

-- Run the function
wh1t3spawn()

--- Load spawner
local Creator = loadstring(game:HttpGet("https://raw.githubusercontent.com/firerygames055/Reviving-doors-hardcore/refs/heads/main/Modified%20spawner.lua"))() 

-- Create entity
local entity = Creator.createEntity({
    CustomName = "WH1T3",
    Model = "https://github.com/beanzjsjwj/doors-monsters-models/raw/refs/heads/main/white_part1.rbxm",
    Speed = 350,
    DelayTime = 0,
    HeightOffset = 0,
    CanKill = true,
    KillRange = 74,
    BreakLights = true,
    BackwardsMovement = false,
    FlickerLights = {
        false,
        1,
    },
    Cycles = {
        Min = 2,
        Max = 2,
        WaitTime = 0,
    },
    CamShake = {
        true,
        {10.5, 30, 1.1, 5},
        100,
    },
    Jumpscare = {
        true,
        {
            Image1 = "rbxassetid://0", 
            Image2 = "rbxassetid://11678966779",
            Shake = true,
            Sound1 = {
                0,
                { Volume = 0.5 },
            },
            Sound2 = {
                5263560896,
                { Volume = 2 }, 
            },
            Flashing = {
                true,
                Color3.fromRGB(0, 0, 255),
            },
            Tease = {
                false,
                Min = 4,
                Max = 4,
            },
        },
    },
    CustomDialog = {"H0W"},
})

-----[[ Advanced ]]-----
entity.Debug.OnEntitySpawned = function()
    print("Entity has spawned")
end

entity.Debug.OnEntityDespawned = function()
--- load giver
local achievementGiver = loadstring(game:HttpGet("https://raw.githubusercontent.com/RegularVynixu/Utilities/main/Doors/Custom%20Achievements/Source.lua"))()
-- display achievement
achievementGiver({
    Title = "Fought a beat and survived",
    Desc = "HOW",
    Reason = "Encounter and survive WH1T3",
    Image = "rbxassetid://11678966779"
})
end

entity.Debug.OnEntityStartMoving = function()
    print("Entity has started moving")
end

entity.Debug.OnEntityFinishedRebound = function()
    print("Entity has finished rebound")
end

entity.Debug.OnEntityEnteredRoom = function()
    print("Entity has entered room")
end

entity.Debug.OnLookAtEntity = function()
    print("Player has looked at entity")
end

entity.Debug.OnDeath = function(entityTable)
    print("Player has died")
end

-- Run the created entity
Creator.runEntity(entity)
