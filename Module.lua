if not VoiceOver or not VoiceOver.DataModules then return end

local durations = _G.WowTTSForever_Durations

if type(durations) ~= "table" then
    print("DFM : donnees vocales indisponibles.")
    return
end

local bridge = {}
local paths = {}
local lengths = {}
local count = 0

for key, duration in pairs(durations) do
    local id, moment = key:match("^(%d+)_(%a+)$")

    if id and type(duration) == "number" then
        if moment == "accept" or moment == "progress" or moment == "complete" then
            local name = tonumber(id) .. "-" .. moment
            lengths[name] = duration
            paths[name] = "Interface/AddOns/WowTTS_Forever/audio/" .. key .. ".ogg"
            count = count + 1
        end
    end
end

bridge.SoundLengthLookupByFileName = lengths
bridge.LookupLocale = "frFR"

function bridge:GetSoundPath(fileName)
    return fileName .. ".ogg"
end

SpokenVoiceOverFREnhancedBridge = bridge

local modules = VoiceOver.DataModules

modules:Register("SpokenVoiceOverFREnhancedBridge", bridge)

local originalResolve = modules.ResolveSoundFile

function modules:ResolveSoundFile(soundData, instead)
    local found = originalResolve(self, soundData, instead)

    if found and soundData.module == bridge then
        soundData.filePath = paths[soundData.fileName]
    end

    return found
end


print("DFM : " .. count .. " voix VoiceOver FR disponibles.")



