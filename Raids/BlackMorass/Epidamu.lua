
local module, L = BigWigs:ModuleDeclaration("Epidamu", "The Black Morass")

module.revision = 30029
module.combatLog = true -- triggers come from the combat log; boss death from UNIT_DIED
module.enabletrigger = module.translatedName
module.toggleoptions = {"drainmana", "temporalconflux", "bosskill"}
module.zonename = {
	AceLibrary("AceLocale-2.2"):new("BigWigs")["The Black Morass"],
	AceLibrary("Babble-Zone-2.2")["The Black Morass"],
}

L:RegisterTranslations("enUS", function() return {
	cmd = "Epidamu",

	drainmana_cmd = "drainmana",
	drainmana_name = "Drain Mana Alert",
	drainmana_desc = "Warn for Drain Mana",
	
	temporalconflux_cmd = "temporalconflux",
	temporalconflux_name = "Temporal Conflux Alert",
	temporalconflux_desc = "Warns for Temporal Conflux",

	bar_drainMana = " Drain Mana",
	
	bar_temporalConflux = " Temporal Conflux",
} end )


L:RegisterTranslations("zhCN", function() return {
	-- Wind汉化修复Turtle-WOW中文数据
	-- Last update: 2024-06-22
    cmd = "Epidamu",

    drainmana_cmd = "drainmana",
    drainmana_name = "法力吸取警报",
    drainmana_desc = "法力吸取出现时进行警告",
    
    temporalconflux_cmd = "temporalconflux",
    temporalconflux_name = "时空涡流警报",
    temporalconflux_desc = "时空涡流出现时进行警告",

    bar_drainMana = "法力吸取",
    
    bar_temporalConflux = "时空涡流",
    you = "you",
} end )
local timer = {
	drainMana = 5,
	temporalConflux = 15,
}
local icon = {
	drainMana = "spell_shadow_siphonmana",
	temporalConflux = "spell_holy_borrowedtime",
}
local color = {
	drainMana = "Blue",
	temporalConflux = "Red",
}
local syncName = {
	drainMana = "EpidamuDrainMana"..module.revision,
	drainManaFade = "EpidamuDrainManaFade"..module.revision,
	temporalConflux = "EpidamuTemporalConflux"..module.revision,
	temporalConfluxFade = "EpidamuTemporalConfluxFade"..module.revision,
}


function module:OnEnable()
	--self:RegisterEvent("CHAT_MSG_SAY", "Event")--Debug

	self:RegisterCombatLog("SPELL_AURA_APPLIED", "Drain Mana", "DrainManaEvent")
	self:RegisterCombatLog("SPELL_AURA_REMOVED", "Drain Mana", "DrainManaFadeEvent")
	self:RegisterCombatLog("SPELL_AURA_APPLIED", "Temporal Conflux", "TemporalConfluxEvent")
	self:RegisterCombatLog("SPELL_AURA_REMOVED", "Temporal Conflux", "TemporalConfluxFadeEvent")
	
		
	self:ThrottleSync(1, syncName.drainMana)
	self:ThrottleSync(1, syncName.drainManaFade)
	self:ThrottleSync(1, syncName.temporalConflux)
	self:ThrottleSync(1, syncName.temporalConfluxFade)
end

function module:OnSetup()
	self.started = nil
end

function module:OnEngage()
end

function module:OnDisengage()
end

-- combat log handlers; ev is described at RegisterCombatLog in Core.lua
function module:DrainManaEvent(ev)
	if ev.destName and BigWigs:IsGroupMember(ev.destFlags) then
		self:Sync(syncName.drainMana .. " " .. ev.destName)
	end
end

function module:DrainManaFadeEvent(ev)
	if ev.destName and BigWigs:IsGroupMember(ev.destFlags) then
		self:Sync(syncName.drainManaFade .. " " .. ev.destName)
	end
end

function module:TemporalConfluxEvent(ev)
	if ev.destName and BigWigs:IsGroupMember(ev.destFlags) then
		self:Sync(syncName.temporalConflux .. " " .. ev.destName)
	end
end

function module:TemporalConfluxFadeEvent(ev)
	if ev.destName and BigWigs:IsGroupMember(ev.destFlags) then
		self:Sync(syncName.temporalConfluxFade .. " " .. ev.destName)
	end
end


function module:BigWigs_RecvSync(sync, rest, nick)
	if sync == syncName.drainMana and rest and self.db.profile.drainmana then
		self:DrainMana(rest)
	elseif sync == syncName.drainManaFade and rest and self.db.profile.drainmana then
		self:DrainManaFade(rest)
	elseif sync == syncName.temporalConflux and rest and self.db.profile.temporalconflux then
		self:TemporalConflux(rest)
	elseif sync == syncName.temporalConfluxFade and rest and self.db.profile.temporalconflux then
		self:TemporalConfluxFade(rest)
	end
end


function module:DrainMana(rest)
	self:Bar(rest..L["bar_drainMana"], timer.drainMana, icon.drainMana, true, color.drainMana)
	
	if BigWigs:PlayerClass() == "PRIEST" or BigWigs:PlayerClass() ~= "PALADIN" then
		self:WarningSign(icon.drainMana, 0.7)
		self:Sound("Info")
	end
end

function module:DrainManaFade(rest)
	self:RemoveBar(rest..L["bar_drainMana"])
end

function module:TemporalConflux(rest)
	self:Bar(rest..L["bar_temporalConflux"], timer.temporalConflux, icon.temporalConflux, true, color.temporalConflux)
end

function module:TemporalConfluxFade(rest)
	self:RemoveBar(rest..L["bar_temporalConflux"])
end
