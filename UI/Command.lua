-- Command related

BINDING_HEADER_CAT_PLUGINNAME = "Cat meow! One-button macro"

local _, englishClass = UnitClass("player")


--Register the cat output command
function MPCatCommand()
    if englishClass ~= "DRUID" then
		DEFAULT_CHAT_FRAME:AddMessage(MPTipsColor.."Class error!")
		return
	end

	MPCat()
end
function MPCatShredCommand()
    if englishClass ~= "DRUID" then
		DEFAULT_CHAT_FRAME:AddMessage(MPTipsColor.."Class error!")
		return
	end

	MPCat(2)
end
function MPBearCommand()
    if englishClass ~= "DRUID" then
		DEFAULT_CHAT_FRAME:AddMessage(MPTipsColor.."Class error!")
		return
	end

	MPBear()
end
function MPBearOneCommand()
    if englishClass ~= "DRUID" then
		DEFAULT_CHAT_FRAME:AddMessage(MPTipsColor.."Class error!")
		return
	end

	MPBear(1)
end
function MPBoomieCommand()
    if englishClass ~= "DRUID" then
		DEFAULT_CHAT_FRAME:AddMessage(MPTipsColor.."Class error!")
		return
	end

	MPBoomie()
end
function MPDHealCommand()
    if englishClass ~= "DRUID" then
		DEFAULT_CHAT_FRAME:AddMessage(MPTipsColor.."Class error!")
		return
	end

	MPDruidAutoHealth()
end

function MPMDotCommand(arg1)
	MPMuiltlineDot()
end

function MPCatUICommand()

    MPCatSettingsCloseAll()
    CatUISettingsCatMenu:Show()

end

function MPCatUIResetCommand()
	MPResetAllSettings()
end

SlashCmdList['CAT1'] = MPCatCommand
SLASH_CAT11 = '/catdps'
SlashCmdList['CAT2'] = MPCatShredCommand
SLASH_CAT21 = '/catshred'
SlashCmdList['BEAR'] = MPBearCommand
SLASH_BEAR1 = '/beardps'
SlashCmdList['BEARONE'] = MPBearOneCommand
SLASH_BEARONE1 = '/bearone'
SlashCmdList['BOOMIE'] = MPBoomieCommand
SLASH_BOOMIE1 = '/boomiedps'
SlashCmdList['DHEAL'] = MPDHealCommand
SLASH_DHEAL1 = '/dheal'

SlashCmdList['MDOT'] = MPMDotCommand
SLASH_MDOT1 = '/mdot'

SlashCmdList['CATUI'] = MPCatUICommand
SLASH_CATUI1 = '/catui'
SlashCmdList['CATRESET'] = MPCatUIResetCommand
SLASH_CATRESET1 = '/catreset'