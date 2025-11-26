-- Define plugin name
local ADDON_NAME = "Settings-MultiTargetDot"

local function ToBoolean(value)
    if value==1 then
        return true
    end

    return false
end

--Create the main frame
CatUISettingsMultiTargetDot = MPCreateFrame(ADDON_NAME.."Frame", 490, "|cFFDD4080 Settings - MultiTarget DOT|r")

local position_y = -50

--Add prompt content area
local TipText = CatUISettingsMultiTargetDot:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
TipText:SetPoint("TOPLEFT", CatUISettingsMultiTargetDot, "TOPLEFT", 20, position_y)
TipText:SetWidth(250)
TipText:SetFont("Fonts\\FRIZQT__.TTF", 12, "OUTLINE") -- Use the OUTLINE parameter
TipText:SetTextColor(1, 0.8, 0)
TipText:SetJustifyH("LEFT")
TipText:SetText("Basic")




local position_y = position_y-40

-- Create radio button - Druid - Moonfire
local checkButton_Moonfire = CreateFrame("CheckButton", ADDON_NAME.."CheckButton", CatUISettingsMultiTargetDot, "UICheckButtonTemplate")
checkButton_Moonfire:SetPoint("TOPLEFT", CatUISettingsMultiTargetDot, "TOPLEFT", 20, position_y)
checkButton_Moonfire:SetScale(0.8)

-- Add text label
local checkText_Moonfire = checkButton_Moonfire:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
checkText_Moonfire:SetFont("Fonts\\FRIZQT__.TTF", 16, "OUTLINE")
checkText_Moonfire:SetTextColor(1, 1, 1)
checkText_Moonfire:SetPoint("LEFT", checkButton_Moonfire, "LEFT", 34, 1)
checkText_Moonfire:SetText("Enable |cFFFF7D0A Druid - Moonfire|r")

-- Set click event
checkButton_Moonfire:SetScript("OnClick", function(self)
    if this:GetChecked() then
        MPMultiTargetDotSaved.Moonfire = 1
    else
        MPMultiTargetDotSaved.Moonfire = 0
    end
end)


local checkButton_InsectSwarm = CreateFrame("CheckButton", ADDON_NAME.."CheckButton", CatUISettingsMultiTargetDot, "UICheckButtonTemplate")
checkButton_InsectSwarm:SetPoint("TOPLEFT", CatUISettingsMultiTargetDot, "TOPLEFT", 340, position_y)
checkButton_InsectSwarm:SetScale(0.8)

-- Add text label
local checkText_InsectSwarm = checkButton_InsectSwarm:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
checkText_InsectSwarm:SetFont("Fonts\\FRIZQT__.TTF", 16, "OUTLINE")
checkText_InsectSwarm:SetTextColor(1, 1, 1)
checkText_InsectSwarm:SetPoint("LEFT", checkButton_InsectSwarm, "LEFT", 34, 1)
checkText_InsectSwarm:SetText("Enable |cFFFF7D0A Druid - Swarm|r")

-- Set click event
checkButton_InsectSwarm:SetScript("OnClick", function(self)
    if this:GetChecked() then
        MPMultiTargetDotSaved.InsectSwarm = 1
    else
        MPMultiTargetDotSaved.InsectSwarm = 0
    end
end)

position_y = position_y-60


-- Create radio button - in combat
local checkButton_InFight = CreateFrame("CheckButton", ADDON_NAME.."CheckButton", CatUISettingsMultiTargetDot, "UICheckButtonTemplate")
checkButton_InFight:SetPoint("TOPLEFT", CatUISettingsMultiTargetDot, "TOPLEFT", 20, position_y)
checkButton_InFight:SetScale(0.8)

-- Add text label
local checkText_InFight = checkButton_InFight:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
checkText_InFight:SetFont("Fonts\\FRIZQT__.TTF", 16, "OUTLINE")
checkText_InFight:SetTextColor(1, 1, 1)
checkText_InFight:SetPoint("LEFT", checkButton_InFight, "LEFT", 34, 1)
checkText_InFight:SetText("MDOT only allowed during combat")

-- Set click event
checkButton_InFight:SetScript("OnClick", function(self)
    if this:GetChecked() then
        MPMultiTargetDotSaved.InFight = 1
    else
        MPMultiTargetDotSaved.InFight = 0
    end
end)

--Create radio button - ignore hard-controlled targets
local checkButton_NoCC = CreateFrame("CheckButton", ADDON_NAME.."CheckButton", CatUISettingsMultiTargetDot, "UICheckButtonTemplate")
checkButton_NoCC:SetPoint("TOPLEFT", CatUISettingsMultiTargetDot, "TOPLEFT", 340, position_y)
checkButton_NoCC:SetScale(0.8)

-- Add text label
local checkText_NoCC = checkButton_NoCC:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
checkText_NoCC:SetFont("Fonts\\FRIZQT__.TTF", 16, "OUTLINE")
checkText_NoCC:SetTextColor(1, 1, 1)
checkText_NoCC:SetPoint("LEFT", checkButton_NoCC, "LEFT", 34, 1)
checkText_NoCC:SetText("Ignore the target (hard to control)")

-- Set click event
checkButton_NoCC:SetScript("OnClick", function(self)
    if this:GetChecked() then
        MPMultiTargetDotSaved.NoCC = 1
    else
        MPMultiTargetDotSaved.NoCC = 0
    end
end)


position_y = position_y-30


--Create a radio button - proactively search for enemies
local checkButton_ScanEnemy = CreateFrame("CheckButton", ADDON_NAME.."CheckButton", CatUISettingsMultiTargetDot, "UICheckButtonTemplate")
checkButton_ScanEnemy:SetPoint("TOPLEFT", CatUISettingsMultiTargetDot, "TOPLEFT", 20, position_y)
checkButton_ScanEnemy:SetScale(0.8)

-- Add text label
local checkText_ScanEnemy = checkButton_ScanEnemy:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
checkText_ScanEnemy:SetFont("Fonts\\FRIZQT__.TTF", 16, "OUTLINE")
checkText_ScanEnemy:SetTextColor(1, 1, 1)
checkText_ScanEnemy:SetPoint("LEFT", checkButton_ScanEnemy, "LEFT", 34, 1)
checkText_ScanEnemy:SetText("Scan for enemies (may cause lag)")

-- Set click event
checkButton_ScanEnemy:SetScript("OnClick", function(self)
    if this:GetChecked() then
        MPMultiTargetDotSaved.ScanEnemy = 1
    else
        MPMultiTargetDotSaved.ScanEnemy = 0
    end
end)



-- Create a radio button - ignore targets that are not in combat
local checkButton_NoCombat = CreateFrame("CheckButton", ADDON_NAME.."CheckButton", CatUISettingsMultiTargetDot, "UICheckButtonTemplate")
checkButton_NoCombat:SetPoint("TOPLEFT", CatUISettingsMultiTargetDot, "TOPLEFT", 340, position_y)
checkButton_NoCombat:SetScale(0.8)

-- Add text label
local checkText_NoCombat = checkButton_NoCombat:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
checkText_NoCombat:SetFont("Fonts\\FRIZQT__.TTF", 16, "OUTLINE")
checkText_NoCombat:SetTextColor(1, 1, 1)
checkText_NoCombat:SetPoint("LEFT", checkButton_NoCombat, "LEFT", 34, 1)
checkText_NoCombat:SetText("Ignore target and no combat")

-- Set click event
checkButton_NoCombat:SetScript("OnClick", function(self)
    if this:GetChecked() then
        MPMultiTargetDotSaved.NoCombat = 1
    else
        MPMultiTargetDotSaved.NoCombat = 0
    end
end)



position_y = position_y-30

--Create radio button - ignore player target
local checkButton_NOPlayer = CreateFrame("CheckButton", ADDON_NAME.."CheckButton", CatUISettingsMultiTargetDot, "UICheckButtonTemplate")
checkButton_NOPlayer:SetPoint("TOPLEFT", CatUISettingsMultiTargetDot, "TOPLEFT", 340, position_y)
checkButton_NOPlayer:SetScale(0.8)

-- Add text label
local checkText_NOPlayer = checkButton_NOPlayer:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
checkText_NOPlayer:SetFont("Fonts\\FRIZQT__.TTF", 16, "OUTLINE")
checkText_NOPlayer:SetTextColor(1, 1, 1)
checkText_NOPlayer:SetPoint("LEFT", checkButton_NOPlayer, "LEFT", 34, 1)
checkText_NOPlayer:SetText("Ignore target player (MCed)")

-- Set click event
checkButton_NOPlayer:SetScript("OnClick", function(self)
    if this:GetChecked() then
        MPMultiTargetDotSaved.NOPlayer = 1
    else
        MPMultiTargetDotSaved.NOPlayer = 0
    end
end)




position_y = position_y + 250

-- Add text label
local checkText_SuperWoW = CatUISettingsMultiTargetDot:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
checkText_SuperWoW:SetFont("Fonts\\FRIZQT__.TTF", 14, "OUTLINE")
checkText_SuperWoW:SetTextColor(1, 1, 1)
checkText_SuperWoW:SetPoint("LEFT", CatUISettingsMultiTargetDot, "LEFT", 20, position_y)
checkText_SuperWoW:SetText("Auto scan enemy targets and apply DOT (SuperWoW)")



--Create button
local myButton = CreateFrame("Button", ADDON_NAME.."ButtonReset", CatUISettingsMultiTargetDot, "UIPanelButtonTemplate")
myButton:SetPoint("TOPLEFT", CatUISettingsMultiTargetDot, "TOPLEFT", 120, -44)
myButton:SetWidth(100)
myButton:SetHeight(22)
myButton:SetFont("Fonts\\FRIZQT__.TTF", 12)
myButton:SetText("Restore default")

--Adjust button texture
myButton:SetNormalTexture("Interface\\Buttons\\UI-Panel-Button-Up")
myButton:SetHighlightTexture("Interface\\Buttons\\UI-Panel-Button-Highlight")
myButton:SetPushedTexture("Interface\\Buttons\\UI-Panel-Button-Down")
myButton:SetDisabledTexture("Interface\\Buttons\\UI-Panel-Button-Disabled")
--Button click event
myButton:SetScript("OnClick", function()
    MPResetMultiTargetDotSettings()
    MPInitMultiTargetDotSettings()
end)


--Add prompt content area
local TipText = CatUISettingsMultiTargetDot:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
TipText:SetPoint("BOTTOM", CatUISettingsMultiTargetDot, "BOTTOM", 0, 9)
TipText:SetWidth(450)
TipText:SetTextColor(0.6, 0.6, 0.6)
TipText:SetJustifyH("CENTER")
TipText:SetText("Macro command - [ |cFFDD4080/MDot|r ]")



-- Configuration file version number
localMultiTargetDotSettingsUIVersion = 10

function MPResetMultiTargetDotSettings()

    MPMultiTargetDotSaved.Version = MultiTargetDotSettingsUIVersion

    --Basic configuration

    MPMultiTargetDotSaved.Moonfire = 1
    MPMultiTargetDotSaved.InsectSwarm = 0

    MPMultiTargetDotSaved.InFight = 1
    MPMultiTargetDotSaved.ScanEnemy = 0
    MPMultiTargetDotSaved.NoCC = 1
    MPMultiTargetDotSaved.NoCombat = 0
    MPMultiTargetDotSaved.NOPlayer = 0


end




function MPInitMultiTargetDotSettings()

    if not MPMultiTargetDotSaved then
        MPMultiTargetDotSaved = {}
        MPResetMultiTargetDotSettings()
    end

    if MPMultiTargetDotSaved.Version ~= MultiTargetDotSettingsUIVersion then
        MPResetMultiTargetDotSettings()
    end

    checkButton_Moonfire:SetChecked(ToBoolean(MPMultiTargetDotSaved.Moonfire))
    checkButton_InsectSwarm:SetChecked(ToBoolean(MPMultiTargetDotSaved.InsectSwarm))

    checkButton_InFight:SetChecked(ToBoolean(MPMultiTargetDotSaved.InFight))
    checkButton_ScanEnemy:SetChecked(ToBoolean(MPMultiTargetDotSaved.ScanEnemy))
    checkButton_NoCC:SetChecked(ToBoolean(MPMultiTargetDotSaved.NoCC))
    checkButton_NoCombat:SetChecked(ToBoolean(MPMultiTargetDotSaved.NoCombat))
    checkButton_NOPlayer:SetChecked(ToBoolean(MPMultiTargetDotSaved.NOPlayer))

end