local oldDB = PasserelleSpokenVoiceOverDB

DFMDB = type(DFMDB) == "table" and DFMDB or {}

if type(oldDB) == "table" then
    for key, value in pairs(oldDB) do
        if DFMDB[key] == nil then
            DFMDB[key] = value
        end
    end
end

PasserelleSpokenVoiceOverDB = nil

local db = DFMDB

if db.showIndicator == nil then
    db.showIndicator = false
end

local panel = CreateFrame("Frame", "DFMOptionsFrame", UIParent, "BackdropTemplate")
panel:SetSize(390, 260)
panel:SetPoint("CENTER")
panel:SetFrameStrata("DIALOG")
panel:SetMovable(true)
panel:EnableMouse(true)
panel:RegisterForDrag("LeftButton")
panel:SetScript("OnDragStart", panel.StartMoving)
panel:SetScript("OnDragStop", panel.StopMovingOrSizing)
panel:SetClampedToScreen(true)
panel:Hide()

panel:SetBackdrop({
    bgFile = "Interface\\DialogFrame\\UI-DialogBox-Background",
    edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border",
    edgeSize = 16,
    insets = { left = 4, right = 4, top = 4, bottom = 4 }
})

local title = panel:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
title:SetPoint("TOP", 0, -22)
title:SetText("DFM - Doublage Francais Maximise")

local close = CreateFrame("Button", nil, panel, "UIPanelCloseButton")
close:SetPoint("TOPRIGHT", -5, -5)

local subtitle = panel:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
subtitle:SetPoint("TOP", title, "BOTTOM", 0, -10)
subtitle:SetText("Configuration de DFM - v1.0.0")

local checkbox = CreateFrame("CheckButton", nil, panel, "UICheckButtonTemplate")
checkbox:SetPoint("TOPLEFT", 25, -90)
checkbox:SetChecked(db.showIndicator)

local checkboxText = checkbox:CreateFontString(nil, "OVERLAY", "GameFontNormal")
checkboxText:SetPoint("LEFT", checkbox, "RIGHT", 5, 0)
checkboxText:SetText("Afficher la provenance des voix")

checkbox:SetScript("OnClick", function(self)
    db.showIndicator = self:GetChecked() and true or false
end)

local status = panel:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
status:SetPoint("TOPLEFT", 30, -155)
status:SetWidth(330)
status:SetJustifyH("LEFT")

local function IsInstalled(name)
    local api = C_AddOns
    if api and api.GetAddOnInfo then
        return api.GetAddOnInfo(name) ~= nil
    end
    return GetAddOnInfo and GetAddOnInfo(name) ~= nil
end

local function Refresh()
    checkbox:SetChecked(db.showIndicator)

    local spoken = IsInstalled("Spoken") and IsInstalled("Spoken_Quests")
    local voiceover = IsInstalled("WowTTS_Forever")

    status:SetText(
        "SpokenFR : " .. (spoken and "|cff00ff00Detecte|r" or "|cffff4444Absent|r") ..
        "\nVoiceOver FR : " .. (voiceover and "|cff00ff00Detecte|r" or "|cffff4444Absent|r")
    )
end

panel:SetScript("OnShow", Refresh)

SLASH_DFM1 = "/dfm"
SLASH_DFM2 = "/psvo"

SlashCmdList["DFM"] = function()
    if panel:IsShown() then
        panel:Hide()
    else
        panel:Show()
    end
end

_G.DFMOptionsFrame = panel
