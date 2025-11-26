-- Define plugin name
local ADDON_NAME = "Settings-CatMenu"

--Create the main frame
CatUISettingsCatMenu = MPCreateFrame(ADDON_NAME .. "Frame", 130, "Settings Interface - Quick Entry")
tinsert(UISpecialFrames, ADDON_NAME .. "Frame")

local position_y = -50

--Add prompt content area
local TipText = CatUISettingsCatMenu:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
TipText:SetPoint("BOTTOM", CatUISettingsCatMenu, "BOTTOM", 0, 9)
TipText:SetWidth(450)
TipText:SetTextColor(0.6, 0.6, 0.6)
TipText:SetJustifyH("CENTER")
TipText:SetText("Open menu command - [ |cFFFFFFFF/CatUI|r ] [ Version: " .. MPCatAddonVer .. " ]")

--Create flat buttons
local function CreateFlatButton(name, parent, width, height, text, onClick)
    local button = CreateFrame("Button", name, parent, "UIPanelButtonTemplate")
    button:SetWidth(width or 90)
    button:SetHeight(height or 26)
    button:SetFont("Fonts\\FRIZQT__.TTF", 14)
    -- Set text
    button:SetText(text or "Button")

    button:SetScript("OnMouseUp", function(self)
        if onClick then onClick(this) end
    end)

    return button
end

local position_x = 94
local position_y = -10
local offset = 100
local height = 0

position_y = position_y - 50

--Add prompt content area
local TipTextDruid = CatUISettingsCatMenu:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
TipTextDruid:SetPoint("TOPLEFT", CatUISettingsCatMenu, "TOPLEFT", 34, position_y - 6)
TipTextDruid:SetWidth(150)
TipTextDruid:SetFont("Fonts\\FRIZQT__.TTF", 14, "OUTLINE")     -- Use the OUTLINE parameter
TipTextDruid:SetTextColor(1, 0.8, 0)
TipTextDruid:SetJustifyH("LEFT")
TipTextDruid:SetText("|cFFFF7D0A Druid|r")

local buttonCat = CreateFlatButton("MyFlatButton1", CatUISettingsCatMenu, nil, nil, "Cat", function()
    MPCatSettingsCloseAll()
    CatUISettingsCatWindow:Show()
end)
buttonCat:SetPoint("TOPLEFT", CatUISettingsCatMenu, "TOPLEFT", position_x, position_y)

local buttonBear = CreateFlatButton("MyFlatButton1", CatUISettingsCatMenu, nil, nil, "Bear", function()
    MPCatSettingsCloseAll()
    CatUISettingsBearWindow:Show()
end)
buttonBear:SetPoint("TOPLEFT", CatUISettingsCatMenu, "TOPLEFT", position_x + offset, position_y)

local buttonBird = CreateFlatButton("MyFlatButton1", CatUISettingsCatMenu, nil, nil, "Boomkin", function()
    MPCatSettingsCloseAll()
    CatUISettingsBoomieWindow:Show()
end)
buttonBird:SetPoint("TOPLEFT", CatUISettingsCatMenu, "TOPLEFT", position_x + offset * 2, position_y)


local buttonHeal = CreateFlatButton("MyFlatButton1", CatUISettingsCatMenu, nil, nil, "Heal", function()
    MPCatSettingsCloseAll()
    CatUISettingsDruidHealWindow:Show()
end)
buttonHeal:SetPoint("TOPLEFT", CatUISettingsCatMenu, "TOPLEFT", position_x + offset * 3, position_y)


local lineDruid = CatUISettingsCatMenu:CreateTexture(nil, "ARTWORK")
lineDruid:SetTexture("Interface\\Tooltips\\UI-Tooltip-Border")
lineDruid:SetTexCoord(0.81, 0.94, 0.5, 1)
lineDruid:SetVertexColor(0.5, 0.5, 0.5)
lineDruid:SetWidth(460)
lineDruid:SetHeight(3)
lineDruid:SetPoint("TOP", CatUISettingsCatMenu, "TOP", 0, position_y - 36)

position_y = position_y - 50

local TipTextNormal = CatUISettingsCatMenu:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
TipTextNormal:SetPoint("TOPLEFT", CatUISettingsCatMenu, "TOPLEFT", 34, position_y - 6)
TipTextNormal:SetWidth(150)
TipTextNormal:SetFont("Fonts\\FRIZQT__.TTF", 14, "OUTLINE") -- Use the OUTLINE parameter
TipTextNormal:SetTextColor(1, 0.8, 0)
TipTextNormal:SetJustifyH("LEFT")
TipTextNormal:SetText("|cFFDD4080General|r")

local buttonNormalDOT = CreateFlatButton("buttonNormalDOT", CatUISettingsCatMenu, nil, nil, "MDOT", function()
    MPCatSettingsCloseAll()
    CatUISettingsMultiTargetDot:Show()
end)
buttonNormalDOT:SetPoint("TOPLEFT", CatUISettingsCatMenu, "TOPLEFT", position_x + offset, position_y)

local buttonNormalMelee = CreateFlatButton("buttonNormalDebug", CatUISettingsCatMenu, nil, nil, "Distance",
    function()
        if not UnitXP_SP3 then
            DEFAULT_CHAT_FRAME:AddMessage(MPTipsColor .. "No UnitXP module found, melee range monitoring cannot be used!")
        else
            MPCatSettingsCloseAll()
            CatUIMelee:Show()
            MPPublicSaved.MeleeWindowDisplay = 1
        end
    end)
buttonNormalMelee:SetPoint("TOPLEFT", CatUISettingsCatMenu, "TOPLEFT", position_x + offset * 2, position_y)

local buttonNormalDebug = CreateFlatButton("buttonNormalDebug", CatUISettingsCatMenu, nil, nil, "Monitoring",
    function()
        MPCatSettingsCloseAll()
        CatDebugWindow:Show()
        MPPublicSaved.DebugWindowDisplay = 1
    end)
buttonNormalDebug:SetPoint("TOPLEFT", CatUISettingsCatMenu, "TOPLEFT", position_x + offset * 3, position_y)


local function InitMenuSettingsPart1()
    if MPPlayerClass == "DRUID" then
        height = height + 50
        position_y = position_y - 50
        TipTextDruid:Show()
        buttonCat:Show()
        buttonBear:Show()
        buttonBird:Show()
        buttonHeal:Show()
        lineDruid:Show()
        TipTextDruid:SetPoint("TOPLEFT", CatUISettingsCatMenu, "TOPLEFT", 34, position_y - 6)
        buttonCat:SetPoint("TOPLEFT", CatUISettingsCatMenu, "TOPLEFT", position_x, position_y)
        buttonBear:SetPoint("TOPLEFT", CatUISettingsCatMenu, "TOPLEFT", position_x + offset, position_y)
        buttonBird:SetPoint("TOPLEFT", CatUISettingsCatMenu, "TOPLEFT", position_x + offset * 2, position_y)
        buttonHeal:SetPoint("TOPLEFT", CatUISettingsCatMenu, "TOPLEFT", position_x + offset * 3, position_y)
        lineDruid:SetPoint("TOP", CatUISettingsCatMenu, "TOP", 0, position_y - 36)
    else
        TipTextDruid:Hide()
        buttonCat:Hide()
        buttonBear:Hide()
        buttonBird:Hide()
        buttonHeal:Hide()
        lineDruid:Hide()
    end
end

function MPInitMenuSettings()
    height = 0
    position_y = -10
    offset = 100

    InitMenuSettingsPart1()

    position_y = position_y - 50
    TipTextNormal:SetPoint("TOPLEFT", CatUISettingsCatMenu, "TOPLEFT", 34, position_y - 6)
    buttonNormalDOT:SetPoint("TOPLEFT", CatUISettingsCatMenu, "TOPLEFT", position_x, position_y)
    buttonNormalMelee:SetPoint("TOPLEFT", CatUISettingsCatMenu, "TOPLEFT", position_x + offset, position_y)
    buttonNormalDebug:SetPoint("TOPLEFT", CatUISettingsCatMenu, "TOPLEFT", position_x + offset * 2, position_y)

    --Set the total window height
    CatUISettingsCatMenu:SetHeight(160 + height)
end
