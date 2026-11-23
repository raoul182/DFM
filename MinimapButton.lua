local button = CreateFrame("Button", "DFMMinimapButton", Minimap)
button:SetSize(31, 31)
button:SetFrameStrata("MEDIUM")
button:SetFrameLevel(8)
button:RegisterForClicks("LeftButtonUp", "RightButtonUp")

local icon = button:CreateTexture(nil, "ARTWORK")
icon:SetSize(16, 16)
icon:SetPoint("CENTER", 0, 1)
icon:SetTexture("Interface\\Icons\\INV_Misc_Book_09")
button.icon = icon


local border = button:CreateTexture(nil, "OVERLAY")
border:SetSize(53, 53)
border:SetPoint("TOPLEFT")
border:SetTexture("Interface\\Minimap\\MiniMap-TrackingBorder")
button:SetHighlightTexture("Interface\\Minimap\\UI-Minimap-ZoomButton-Highlight")

button:SetPoint("TOPLEFT", Minimap, "TOPLEFT", -10, 10)

button:SetScript("OnClick", function()
    local panel = _G.DFMOptionsFrame

    if not panel then return end

    if panel:IsShown() then
        panel:Hide()
    else
        panel:Show()
    end
end)

button:SetScript("OnEnter", function(self)
    GameTooltip:SetOwner(self, "ANCHOR_LEFT")
    GameTooltip:AddLine("DFM - Doublage Francais Maximise")
    GameTooltip:AddLine("Clic : ouvrir les options", 1, 1, 1)
    GameTooltip:Show()
end)

button:SetScript("OnLeave", function()
    GameTooltip:Hide()
end)
