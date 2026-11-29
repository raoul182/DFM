-- DFM - Native Spoken resolution with VoiceOver FR fallback

local modules = VoiceOver and VoiceOver.DataModules
local durations = _G.WowTTSForever_Durations

if not modules or type(modules.ResolveSoundFile) ~= "function"
    or type(durations) ~= "table" then
    return
end

local original = modules.ResolveSoundFile
local sounds = {}
local count = 0

for key, duration in pairs(durations) do
    local id, moment = key:match("^(%d+)_(%a+)$")

    if id and type(duration) == "number" and duration > 0 then
        if moment == "accept" or moment == "progress"
            or moment == "complete" then

            local name = tonumber(id) .. "-" .. moment

            sounds[name] = {
                path = "Interface\\AddOns\\WowTTS_Forever\\audio\\" .. key .. ".ogg",
                length = duration
            }

            count = count + 1
        end
    end
end

if count == 0 then return end

local bridge = {
    METADATA = {
        AddonName = "DFM",
        Language = "frFR",
        Voice = "frFR",
        ModulePriority = 1
    }
}

function modules:ResolveSoundFile(soundData, instead)
    if original(self, soundData, instead) then
        return true
    end

    local name = soundData.lineFile or instead or soundData.fileName

    if type(name) ~= "string" then
        return false
    end

    local audio = sounds[name]

    if not audio then
        return false
    end

    soundData.fileName = name
    soundData.filePath = audio.path
    soundData.length = audio.length
    soundData.language = "frFR"
    soundData.module = bridge
    soundData.timings = nil
    soundData.packText = nil
    soundData.pieces = nil

    return true
end

_G.DFMFallbackReady = true

print("|cff00ccffDFM|r : " .. count ..
    " doublages de secours disponibles.")
