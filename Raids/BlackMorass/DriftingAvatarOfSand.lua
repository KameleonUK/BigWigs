
local module, L = BigWigs:ModuleDeclaration("Drifting Avatar of Sand", "The Black Morass")

module.revision = 30029
module.combatLog = true -- triggers come from the combat log; boss death from UNIT_DIED
module.enabletrigger = module.translatedName
module.toggleoptions = {"blindingsand", "bosskill"}
module.zonename = {
	AceLibrary("AceLocale-2.2"):new("BigWigs")["The Black Morass"],
	AceLibrary("Babble-Zone-2.2")["The Black Morass"],
}

L:RegisterTranslations("enUS", function() return {
	cmd = "DriftingAvatarOfSand",

	blindingsand_cmd = "blindingsand",
	blindingsand_name = "Blinding Sand Alert",
	blindingsand_desc = "Warn for Blinding Sand",
	
	bar_blindingSand = " Blinded",
} end )


L:RegisterTranslations("zhCN", function() return {
	-- Wind汉化修复Turtle-WOW中文数据
	-- Last update: 2024-06-22
    cmd = "DriftingAvatarOfSand",

    blindingsand_cmd = "blindingsand",
    blindingsand_name = "致盲沙尘警报",
    blindingsand_desc = "致盲沙尘出现时进行警告",
    
    bar_blindingSand = "致盲",
    you = "you",
} end )
local timer = {
	blindingSand = 5,
}
local icon = {
	blindingSand = "spell_shadow_mindsteal",
}
local color = {
	blindingSand = "Black",
}
local syncName = {
	blindingSand = "DriftingAvatarOfSandBlindingSand"..module.revision,
	blindingSandFade = "DriftingAvatarOfSandBlindingSandFade"..module.revision,
}


function module:OnEnable()
	--self:RegisterEvent("CHAT_MSG_SAY", "Event")--Debug

	self:RegisterCombatLog("SPELL_AURA_APPLIED", "Blinding Sand", "BlindingSandEvent")
	self:RegisterCombatLog("SPELL_AURA_REMOVED", "Blinding Sand", "BlindingSandFadeEvent")
	
		
	self:ThrottleSync(0, syncName.blindingSand)
	self:ThrottleSync(0, syncName.blindingSandFade)
end

function module:OnSetup()
	self.started = nil
end

function module:OnEngage()
end

function module:OnDisengage()
end

-- combat log handlers; ev is described at RegisterCombatLog in Core.lua
function module:BlindingSandEvent(ev)
	if ev.destName and BigWigs:IsGroupMember(ev.destFlags) then
		self:Sync(syncName.blindingSand .. " " .. ev.destName)
	end
end

function module:BlindingSandFadeEvent(ev)
	if ev.destName and BigWigs:IsGroupMember(ev.destFlags) then
		self:Sync(syncName.blindingSandFade .. " " .. ev.destName)
	end
end


function module:BigWigs_RecvSync(sync, rest, nick)
	if sync == syncName.blindingSand and rest and self.db.profile.blindingsand then
		self:BlindingSand(rest)
	elseif sync == syncName.blindingSandFade and rest and self.db.profile.blindingsand then
		self:BlindingSandFade(rest)
	end
end


function module:BlindingSand(rest)
	self:Bar(rest..L["bar_blindingSand"], timer.blindingSand, icon.blindingSand, true, color.blindingSand)
end

function module:BlindingSandFade(rest)
	self:RemoveBar(rest..L["bar_blindingSand"])
end
