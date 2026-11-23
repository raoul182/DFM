local function Identify(clip)
    if not clip then return nil end
    if clip.textOnly then return nil end

    local path = string.lower(clip.filePath or clip.path or "")

    if path:find("spokenvoiceoverfrenhancedbridge", 1, true) or path:find("wowtts_forever", 1, true) then
        return "VoiceOver FR", 0.40, 0.70, 1
    elseif path:find("spokenquests", 1, true)
        and path:find("frfr", 1, true) then
        return "SpokenFrench", 0.35, 0.85, 0.45
    elseif path ~= "" then
        return "Autre doublage", 0.85, 0.75, 0.40
    end
end

local function CreateLabel(parent)
    local frame = CreateFrame("Frame", nil, parent)
    frame:SetSize(230, 22)
    frame:SetFrameStrata("FULLSCREEN_DIALOG")

    local bg = frame:CreateTexture(nil, "BACKGROUND")
    bg:SetAllPoints()
    bg:SetColorTexture(0.04, 0.04, 0.04, 0.85)

    local label = frame:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    label:SetPoint("CENTER")
    frame.label = label
    frame:Hide()

    return frame
end

local function Display(frame, clip)
    local name, r, g, b = Identify(clip)
    if name then
        frame.label:SetText(name)
        frame.label:SetTextColor(r, g, b)
        frame:Show()
    else
        frame:Hide()
    end
end

local driver = CreateFrame("Frame")
local outside
local inside
local elapsedTotal = 0

driver:SetScript("OnUpdate", function(_, elapsed)
    elapsedTotal = elapsedTotal + elapsed
    if elapsedTotal < 0.25 then return end
    elapsedTotal = 0

    local db = DFMDB

    if db and db.showIndicator == false then
        if inside then inside:Hide() end
        if outside then outside:Hide() end
        return
    end

    if not Spoken or not Spoken.GetNowPlaying then
        if inside then inside:Hide() end
        if outside then outside:Hide() end
        return
    end

    local clip = Spoken:GetNowPlaying()
    local dialogue = _G.DUIQuestFrame

    if dialogue and dialogue:IsVisible() then
        if outside then outside:Hide() end

        if not inside then
            inside = CreateLabel(dialogue)
            inside:SetPoint("TOP", dialogue, "TOP", 0, -10)
        end

        Display(inside, clip)
    else
        if inside then inside:Hide() end
        if outside then outside:Hide() end
    end
end)
