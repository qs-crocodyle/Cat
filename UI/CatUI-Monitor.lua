-- Define plugin name
local ADDON_NAME = "CatUI"

--Create the main frame
CatDebugWindow = CreateFrame("Frame", ADDON_NAME.."Frame", UIParent)
CatDebugWindow:Hide()

--Set the basic properties of the window
CatDebugWindow:SetWidth(240)
CatDebugWindow:SetHeight(480)
CatDebugWindow:SetPoint("CENTER", UIParent, "CENTER", 0, 0)
CatDebugWindow:SetFrameLevel(1)

--Create Tooltip-style backgrounds and borders
CatDebugWindow:SetBackdrop({
    bgFile = "Interface\\Tooltips\\UI-Tooltip-Background",
    edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border",
    tile = true,
    tileSize = 16,
    edgeSize = 16,
    insets = { left = 4, right = 4, top = 4, bottom = 4 }
})
CatDebugWindow:SetBackdropColor(0.1, 0.1, 0.2, 0.7)
--CatDebugWindow:SetBackdropBorderColor(0.5, 0.5, 0.5, 0.1)
CatDebugWindow:SetScale(0.8)

-- Make the window movable
CatDebugWindow:EnableMouse(true)
CatDebugWindow:SetMovable(true)
CatDebugWindow:RegisterForDrag("LeftButton")
CatDebugWindow:SetScript("OnDragStart", function()
    CatDebugWindow:StartMoving()
end)
CatDebugWindow:SetScript("OnDragStop", function()
    CatDebugWindow:StopMovingOrSizing()
end)

-- Add title text
local title = CatDebugWindow:CreateFontString(nil, "OVERLAY", "GameFontNormal")
title:SetPoint("TOPLEFT", CatDebugWindow, "TOPLEFT", 10, -10)
title:SetText("Cat meow! Real-time monitoring")

-- Add standard close button (aligns title row exactly)
local closeButton = CreateFrame("Button", nil, CatDebugWindow, "UIPanelCloseButton")
closeButton:SetWidth(32)
closeButton:SetHeight(32)
closeButton:SetPoint("TOPRIGHT", CatDebugWindow, "TOPRIGHT", -5, -2) -- The Y coordinate is adjusted to -10, completely aligned with the title
-- Set click event
closeButton:SetScript("OnClick", function(self)
    MPPublicSaved.DebugWindowDisplay = 0
    CatDebugWindow:Hide()
    DEFAULT_CHAT_FRAME:AddMessage(MPTipsColor.."The real-time monitoring window is closed and can be opened in the menu.")
end)

-- Add separator line
local divider = CatDebugWindow:CreateTexture(nil, "ARTWORK")
divider:SetTexture("Interface\\Tooltips\\UI-Tooltip-Border")
divider:SetTexCoord(0.81, 0.94, 0.5, 1)
divider:SetVertexColor(0.5, 0.5, 0.5)
divider:SetWidth(230)
divider:SetHeight(4)
divider:SetPoint("TOP", CatDebugWindow, "TOP", 0, -30)

--Add text content area
MPUIcontentText = CatDebugWindow:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
MPUIcontentText:SetPoint("TOPLEFT", CatDebugWindow, "TOPLEFT", 15, -40)
MPUIcontentText:SetWidth(250)
MPUIcontentText:SetTextColor(1.0, 1.0, 1.0)
MPUIcontentText:SetJustifyH("LEFT")
MPUIcontentText:SetText(" ")

--Add prompt content area
local TipText = CatDebugWindow:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
TipText:SetPoint("BOTTOM", CatDebugWindow, "BOTTOM", 0, 9)
TipText:SetWidth(250)
TipText:SetTextColor(0.6, 0.6, 0.6)
TipText:SetJustifyH("CENTER")
TipText:SetText("[Version: "..MPCatAddonVer.." ]")


--

function MPRefreshInfoUI()
    --Do not refresh properties if the window is not open
    if not CatDebugWindow:IsVisible() then
        return
    end

    local Text
    local _, englishClass = UnitClass("player")


    --[[Detection module related
    Text = "|cFFAAAAAA - Module Information - |r\n\n"

    Text = Text .. "Client Language..."..ClientLanguage

    if SUPERWOW_STRING then
        Text = Text .. "\nSuperWoW module...|cFF6dff7b found "..SUPERWOW_VERSION.."|r"
    else
        Text = Text .. "\nSuperWoW module...|cFF888888 not found|r"
    end

    if UnitXP_SP3 then
        local compileTime = UnitXP("version", "coffTimeDateStamp");
        Text = Text .. "\nUnitXP module...|cFF6dff7b found "..date("%Y-%m-%d", compileTime).."|r"
    else
        Text = Text .. "\nUnitXP module...|cFF888888 not found|r"
    end

    if nampower then
        Text = Text .. "\nnampower module...|cFF6dff7bfound|r"
    else
        Text = Text .. "\nnampower module...|cFF888888 not found|r"
    end
        
    if CatMod then
        Text = Text .. "\nCat module...|cFF6dff7bfound|r"
    else
        Text = Text .. "\nCat module...|cFF888888 not found|r"
    end


    Text = Text .. "\n"
    ]]


    -- Common properties
    Text = textSystemInfo .. "\n|cFFAAAAAA - Common parameters - |r\n"


    local t = UnitExists("target")
    if t and UnitXP_SP3 then
        if MPCheckBehind(1) then
            Text = Text .. "\nTarget facing... |cFF6dff7b facing away|r"
        else
            Text = Text .. "\nThe target is facing... |cFFff5c36front|r"
        end

        if UnitIsVisible("target") then
            Text = Text .. "\nTarget distance... ".. string.format("%.1f", UnitXP("distanceBetween", "player", "target"))
        else
            Text = Text .. "\nTarget distance... beyond visible distance"
        end

    elseif not UnitXP_SP3 then
        Text = Text .. "\nTarget heading... |cFF888888 UnitXP not found|r"
        Text = Text .. "\nTarget distance... |cFF888888 UnitXP not found|r"
    else
        Text = Text .. "\nTarget heading... |cFF888888 has no target|r"
        Text = Text .. "\nTarget distance... |cFF888888 has no target|r"
    end

    if t and MPTargetBleed then
        Text = Text .. "\nTarget bleeds... |cFF6dff7b can bleed|r"
    elseif t and not MPTargetBleed then
        Text = Text .. "\nTarget bleeds... |cFFff5c36 cannot bleed|r"
    else
        Text = Text .. "\nTarget bleeds... |cFF888888 has no target|r"
    end

    if t and MPIsDrain() then
        Text = Text .. "\nTarget leechs life... |cFF6dff7b can leech life|r"
    elseif t and not MPIsDrain() then
        Text = Text .. "\nTarget leechs life... |cFFff5c36 cannot leech life|r"
    else
        Text = Text .. "\nTarget leechs blife... |cFF888888 has no target|r"
    end

    if t and MPIsBossTarget() then
        Text = Text .. "\nTarget type... |cFF6dff7bBOSS|r"
    elseif t and not MPIsBossTarget() then
        Text = Text .. "\nTarget type... normal"
    else
        Text = Text .. "\nTarget type... |cFF888888 has no target|r"
    end

    if not SuperWow then
        Text = Text .. "\nEnemies around... |cFF888888SuperWoW not found|r"
    else
        local a,b = MPScanNearbyEnemiesCount()
        Text = Text .. "\nSurrounding enemies... "..a.." |cFF888888(Active target: "..b..")|r"
    end

    if MPPlayerIsMoving then
        Text = Text .. "\nMoving status... |cFF6dff7b moving|r"
    else
        Text = Text .. "\nMoving state... |cFF888888Standstill|r"
    end

    if MPGetGCD() < MPGCDMax() then
        Text = Text .. "\nGlobal Cooldown (GCD)… "..string.format("%.1f", MPGCDMax()-MPGetGCD())
    else
        Text = Text .. "\nGlobal Cooldown (GCD)… |cFF888888 has been cooled|r"
    end

    Text = Text .. "\nNormal attack (main)… "..string.format("%.1f", MPGetMainHandLeft())

    Text = Text .. "\n"


    -- Class parameters

    if englishClass == "WARRIOR" then
        Text = Text .. "\nClass: |cFFC79C6E Warrior|r"
    elseif englishClass == "ROGUE" then
        Text = Text .. "\nClass: |cFFFFF569 Rogue|r"
    elseif englishClass == "MAGE" then
        Text = Text .. "\nClass: |cFF69CCF0 Mage|r"
    elseif englishClass == "HUNTER" then
        Text = Text .. "\nClass: |cFFABD473Hunter|r"
    elseif englishClass == "PRIEST" then
        Text = Text .. "\nClass: |cFFFFFFFF Priest|r"
    elseif englishClass == "WARLOCK" then
        Text = Text .. "\nClass: |cFF9482C9 Warlock|r"
    elseif englishClass == "DRUID" then
        Text = Text .. "\nClass: |cFFFF7D0A Druid|r"
    elseif englishClass == "PALADIN" then
        Text = Text .. "\nClass: |cFFF58CBA Paladin|r"
    elseif englishClass == "SHAMAN" then
        Text = Text .. "\nClass: |cFF0070DE Shaman|r"
    else
        Text = Text .. "\nUnknown Class"
    end

    local level = UnitLevel("player")
    if level >= 60 then
        Text = Text .. "Level:" ..level .. "\n"
    else
        Text = Text .. " |cFFff5c36Level: " ..level .. " (Not supported) |r\n"
    end

    local a,guid=UnitExists("target")


    -- Druid
    if englishClass == "DRUID" then
        Text = Text .. "\n|cFFAAAAAA - Dynamic monitoring status - |r\n"

        if MPGetOmen() then
            Text = Text .. "\nClear Omen... "..string.format("%.1f", 15-(GetTime()-MPGetOmenTimer()) )
        else
            Text = Text .. "\nClear Omen... |cFF888888 is not activated|r"
        end


        -- Ravage
        if MPGetRavageDot() then
            if SuperWow then
                local check = MPGetRavageCheck()
                if check[guid] then
                    Text = Text .. "\nRavage... "..string.format("%.1f", MPDruidRavageDuration-(GetTime()-check[guid]))
                end
            else
                Text = Text .. "\nRavage... |cFF6dff7bactivate|r"
            end
        else
            Text = Text .. "\nRavage... |cFF888888 is not activated (duration: "..MPDruidRavageDuration.." seconds)|r"
        end

        -- swipe
        if MPGetRakeDot() then
            if SuperWow then
                local check = MPGetRakeCheck()
                if check[guid] then
                    Text = Text .. "\nRake... "..string.format("%.1f", MPDruidRakeDuration-(GetTime()-check[guid]))
                end
            else
                Text = Text .. "\nRake... "..string.format("%.1f", MPDruidRakeDuration-(GetTime()-MPGetRakeCheckUnSW()))
            end
        else
            Text = Text .. "\nRake... |cFF888888 is not activated (duration: "..MPDruidRakeDuration.." seconds)|r"
        end

        -- Rip
        if MPGetRipDot() then
            if SuperWow then
                local check = MPGetRipCheck()
                if check[guid] then
                    Text = Text .. "\nRip... "..string.format("%.1f", MPDruidRipDuration-(GetTime()-check[guid]))
                end
            else
                Text = Text .. "\nRip... |cFF6dff7bactivate|r"
            end
        else
            Text = Text .. "\nRip... |cFF888888 is not activated (duration: "..MPDruidRipDuration.." seconds)|r"
        end

        -- Moonfire
        if MPGetMoonfireDot() then
            if SuperWow then
                local check = MPGetMoonfireCheck()
                if check[guid] then
                    Text = Text .. "\nMoonfire… "..string.format("%.1f", MPDruidMoonfireDuration-(GetTime()-check[guid]))
                end
            else
                Text = Text .. "\nMoonfire… "..string.format("%.1f", MPDruidMoonfireDuration-(GetTime()-MPGetMoonfireCheckUnSW()))
            end
        else
            Text = Text .. "\nMoonfire... |cFF888888 is not activated (duration: "..MPDruidMoonfireDuration.." seconds)|r"
        end

        -- Swarm
        if MPGetInsectSwarmDot() then
            if SuperWow then
                local check = MPGetInsectSwarmCheck()
                if check[guid] then
                    Text = Text .. "\nInsect Swarm... "..string.format("%.1f", MPDruidInsectSwarmDuration-(GetTime()-check[guid]))
                end
            else
                Text = Text .. "\nInsect swarm... |cFF6dff7bactivate|r"
            end
        else
            Text = Text .. "\nInsect Swarm... |cFF888888 is not activated (duration: "..MPDruidInsectSwarmDuration.." seconds)|r"
        end

        -- Tiger’s Fury
        if MPMHTimer then
            if GetTime()-MPMHTimer<18 then
                Text = Text .. "\nTiger’s Fury... |cFF6dff7b"..string.format("%.1f", 18-(GetTime()-MPMHTimer) ).."|r"
            else
                Text = Text .. "\nTiger's Fury... |cFF888888 is not activated|r"
            end
        else
            Text = Text .. "\nTiger's Fury... |cFF888888 is not activated|r"
        end

        --T3.5
        -- if MPGetDruidAshamane() then
        --     Text = Text .. "\nAshaman's Wrath... |cFF6dff7bActivate|r"
        -- elseif MPDruidPrimalFury>0 then
        --     Text = Text .. "\nAshaman's Fury... |cFF6dff7b"..MPDruidPrimalFury.."|r"
        -- else
        --     Text = Text .. "\nAshaman's Wrath... |cFF888888 is not activated|r"
        -- end

        Text = Text .. "\nAutomatic energy recovery... "..string.format("%.1f", MPGetRestoredEnergy() ).."|r"
    else
        Text = Text .. "\n|cFF888888 has no matching macro parameter|r"
    end


    MPUIcontentText:SetText(Text)
end


function MPCatUISliderRegionHide(slider)
    local region1, region2, region3, region4,region5,region6,region7,region8,region9 = slider:GetRegions()
    if region4 then region4:Hide() end
    if region5 then region5:Hide() end
    if region6 then region6:Hide() end
    if region7 then region7:Hide() end
    if region8 then region8:Hide() end
    if region9 then region9:Hide() end

    _G[slider:GetName().."Low"]:Hide()
    _G[slider:GetName().."High"]:Hide()

end


function MPCreateFrame(addonname, fheight, titlestr)
    --Create the main frame
    local valueWindow = CreateFrame("Frame", addonname, UIParent)
    valueWindow:Hide()

    --tinsert(UISpecialFrames, addonname)

    --Set the basic properties of the window
    valueWindow:SetWidth(520)
    valueWindow:SetHeight(fheight)
    valueWindow:SetPoint("CENTER", UIParent, "CENTER", 0, 0)
    valueWindow:SetFrameLevel(1)

    --Create Tooltip-style backgrounds and borders
    valueWindow:SetBackdrop({
        bgFile = "Interface\\Tooltips\\UI-Tooltip-Background",
        edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border",
        tile = true,
        tileSize = 16,
        edgeSize = 16,
        insets = { left = 4, right = 4, top = 4, bottom = 4 }
    })
    valueWindow:SetBackdropColor(0.1, 0.1, 0.2, 0.85)
    valueWindow:SetScale(0.9)

    -- Make the window movable
    valueWindow:EnableMouse(true)
    valueWindow:SetMovable(true)
    valueWindow:RegisterForDrag("LeftButton")
    valueWindow:SetScript("OnDragStart", function()
        valueWindow:StartMoving()
    end)
    valueWindow:SetScript("OnDragStop", function()
        valueWindow:StopMovingOrSizing()
    end)

    -- Add title text
    local title = valueWindow:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    title:SetPoint("TOP", valueWindow, "TOP", 0, -11)
    title:SetText(titlestr)
    title:SetJustifyH("CENTER")

    local cr = valueWindow:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    cr:SetPoint("TOPLEFT", valueWindow, "TOPLEFT", 10, -12)
    cr:SetFont("Fonts\\FRIZQT__.TTF", 12)
    cr:SetText("\67\97\116\32\229\150\181\239\188\129")

    -- Add standard close button
    local closeButton = CreateFrame("Button", nil, valueWindow, "UIPanelCloseButton")
    closeButton:SetWidth(32)
    closeButton:SetHeight(32)
    closeButton:SetPoint("TOPRIGHT", valueWindow, "TOPRIGHT", -5, -2)

    -- Add separator line
    local divider = valueWindow:CreateTexture(nil, "ARTWORK")
    divider:SetTexture("Interface\\Tooltips\\UI-Tooltip-Border")
    divider:SetTexCoord(0.81, 0.94, 0.5, 1)
    divider:SetVertexColor(0.5, 0.5, 0.5)
    divider:SetWidth(510)
    divider:SetHeight(4)
    divider:SetPoint("TOP", valueWindow, "TOP", 0, -30)

    return valueWindow
end

function MPCreateCheckButton(father, name, x, y, str)
    -- Create radio button - Fury
    local valueButon = CreateFrame("CheckButton", name, father, "UICheckButtonTemplate")
    valueButon:SetPoint("TOPLEFT", father, "TOPLEFT", x, y)
    valueButon:SetScale(0.8)

    -- Add text label
    local checkText_Fury = valueButon:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    checkText_Fury:SetFont("Fonts\\FRIZQT__.TTF", 16, "OUTLINE")
    checkText_Fury:SetTextColor(1, 1, 1)
    checkText_Fury:SetPoint("LEFT", valueButon, "LEFT", 34, 1)
    checkText_Fury:SetText(str)

    return valueButon
end

function MPCreateButton(father, name, text, x, y, w, h)
    local myButton = CreateFrame("Button", name, father, "UIPanelButtonTemplate")
    myButton:SetPoint("TOPLEFT", father, "TOPLEFT", 120, -44)
    myButton:SetWidth(w)
    myButton:SetHeight(h)
    myButton:SetFont("Fonts\\FRIZQT__.TTF", 12)
    myButton:SetText(text)

    --Adjust button texture
    myButton:SetNormalTexture("Interface\\Buttons\\UI-Panel-Button-Up")
    myButton:SetHighlightTexture("Interface\\Buttons\\UI-Panel-Button-Highlight")
    myButton:SetPushedTexture("Interface\\Buttons\\UI-Panel-Button-Down")
    myButton:SetDisabledTexture("Interface\\Buttons\\UI-Panel-Button-Disabled")
    return myButton
end