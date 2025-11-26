-- Define plugin name
local ADDON_NAME = "CatUI-Melee"

CatUIMelee = CreateFrame("Frame", ADDON_NAME.."Frame", UIParent)
CatUIMelee:Hide()

--Set the basic properties of the window
CatUIMelee:SetWidth(80)
CatUIMelee:SetHeight(80)
CatUIMelee:SetPoint("CENTER", UIParent, "CENTER", 0, 0)
CatUIMelee:SetFrameLevel(1)
CatUIMelee:SetBackdropBorderColor(0.5, 0.5, 0.5, 0.1)
CatUIMelee:SetBackdropColor(0.1, 0.1, 0.2, 0.1)
CatUIMelee:SetScale(0.5)

-- Make the window movable
CatUIMelee:EnableMouse(true)
CatUIMelee:SetMovable(true)
CatUIMelee:RegisterForDrag("LeftButton")
CatUIMelee:SetScript("OnDragStart", function()
    CatUIMelee:StartMoving()
end)
CatUIMelee:SetScript("OnDragStop", function()
    CatUIMelee:StopMovingOrSizing()
end)


-- Add standard close button (aligns title row exactly)
local closeButton = CreateFrame("Button", nil, CatUIMelee, "UIPanelCloseButton")
closeButton:SetWidth(32)
closeButton:SetHeight(32)
closeButton:SetPoint("TOPRIGHT", CatUIMelee, "TOPRIGHT", 2, 2) -- The Y coordinate is adjusted to -10, completely aligned with the title
-- Set click event
closeButton:SetScript("OnClick", function(self)
    CatUIMelee:Hide()
    MPPublicSaved.MeleeWindowDisplay = 0
end)



-- Create texture (picture)
local texture = CatUIMelee:CreateTexture(nil, "BACKGROUND")
texture:SetTexture("Interface\\Icons\\Ability_Warrior_ShieldBreak") -- Image path
texture:SetAllPoints() -- Spread the entire parent Frame
texture:SetAlpha(1.0)

local TipText = CatUIMelee:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
TipText:SetPoint("BOTTOM", CatUIMelee, "BOTTOM", 0, 9)
TipText:SetWidth(250)
TipText:SetFont("Fonts\\FRIZQT__.TTF", 24, "OUTLINE") -- Use the OUTLINE parameter
TipText:SetTextColor(1.0, 1.0, 1.0)
TipText:SetJustifyH("CENTER")
TipText:SetText("")





local inMeleeRange = 0

function MPCatUIMeleeRun()

    if not CatUIMelee:IsVisible() then
        return
    end

    if not UnitXP_SP3 then
        DEFAULT_CHAT_FRAME:AddMessage(MPTipsColor.."No UnitXP module found, melee range monitoring cannot be used!")
        CatUIMelee:Hide()
        MPPublicSaved.MeleeWindowDisplay = 0
    end

    if UnitExists("target") then
        if UnitName("player") == UnitName("target") then
            CatUIMelee:SetAlpha(0.2)
            texture:SetTexture("Interface\\Icons\\INV_Misc_Gem_Pearl_06")
            TipText:SetText("")
        else
            inMeleeRange = UnitXP("distanceBetween", "player", "target")
            if inMeleeRange then
                if UnitXP("behind", "target", "player") then
                    TipText:SetText("|cFFFF0000"..string.format("%.0f",inMeleeRange))
                    CatUIMelee:SetAlpha(0.2)
                else
                    if inMeleeRange<=2.0 then
                        TipText:SetText("|cFF00FF00"..string.format("%.0f",inMeleeRange))
                        CatUIMelee:SetAlpha(0.9)
                    else
                        TipText:SetText("|cFFFFFFFF"..string.format("%.0f",inMeleeRange))
                        CatUIMelee:SetAlpha(0.2)
                    end
                end
            else
                CatUIMelee:SetAlpha(0.2)
                TipText:SetText("")
            end


            if MPCheckBehind(1) then
                texture:SetTexture("Interface\\Icons\\INV_Misc_Gem_Pearl_06") -- Image path
            else
                texture:SetTexture("Interface\\Icons\\INV_Misc_Gem_Pearl_05") -- Image path
            end
        end
    else
        CatUIMelee:SetAlpha(0.2)
        texture:SetTexture("Interface\\Icons\\INV_Misc_Gem_Pearl_06")
        TipText:SetText("")
    end


end