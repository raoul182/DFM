-- DFM - Doublage Francais Maximise
-- Compatibilite WowTTS Forever
-- Neutralise uniquement les lectures automatiques de quetes.

local function TrouverWowTTS()
    if type(GetFramesRegisteredForEvent) ~= "function" then
        return nil, 0
    end

    local candidats = {}
    local frames = { GetFramesRegisteredForEvent("QUEST_DETAIL") }

    for _, frame in ipairs(frames) do
        if frame:IsEventRegistered("QUEST_PROGRESS")
            and frame:IsEventRegistered("QUEST_COMPLETE")
            and frame:IsEventRegistered("QUEST_FINISHED")
            and frame:IsEventRegistered("QUEST_ACCEPTED")
            and frame:IsEventRegistered("GOSSIP_SHOW")
            and frame:IsEventRegistered("GOSSIP_CLOSED")
            and frame:IsEventRegistered("QUEST_GREETING")
            and frame:IsEventRegistered("CHAT_MSG_ADDON") then

            table.insert(candidats, frame)
        end
    end

    if #candidats == 1 then
        return candidats[1], 1
    end

    return nil, #candidats
end

local diagnostic = CreateFrame("Frame")
diagnostic:RegisterEvent("PLAYER_LOGIN")

diagnostic:SetScript("OnEvent", function()
    if not (C_AddOns and C_AddOns.IsAddOnLoaded and C_AddOns.IsAddOnLoaded("WowTTS_Forever")) then
        print("|cff00ccffDFM|r : WowTTS Forever absent.")
        return
    end

    if not _G.DFMFallbackReady then
        print("|cffff9900DFM|r : secours indisponible, WowTTS conserve.")
        return
    end

    local frame, nombre = TrouverWowTTS()

    if frame then
        frame:UnregisterEvent("QUEST_DETAIL")
        frame:UnregisterEvent("QUEST_PROGRESS")
        frame:UnregisterEvent("QUEST_COMPLETE")

        print("|cff00ff00DFM|r : lectures automatiques WowTTS neutralisees.")
    else
        print("|cffff9900DFM|r : identification impossible (" .. nombre .. " candidats).")
    end
end)
