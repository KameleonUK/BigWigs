
local module, L = BigWigs:ModuleDeclaration("Atiesh", "Stratholme")

module.revision = 30092
module.combatLog = true -- triggers come from the combat log; boss death from UNIT_DIED
module.enabletrigger = module.translatedName
module.toggleoptions = {"unholyaura", "shadowbolt", "breathofsargeras", "bosskill"}
module.zonename = {
	AceLibrary("AceLocale-2.2"):new("BigWigs")["Outdoor Raid Bosses Zone"],
	AceLibrary("Babble-Zone-2.2")["Stratholme"],
}

L:RegisterTranslations("enUS", function() return {
	cmd = "Atiesh",

	unholyaura_cmd = "unholyaura",
	unholyaura_name = "Unholy Aura Alert",
	unholyaura_desc = "Warn for Unholy Aura",

	shadowbolt_cmd = "shadowbolt",
	shadowbolt_name = "Shadow Bolt Alert",
	shadowbolt_desc = "Warns for Shadow Bolt",
	
	breathofsargeras_cmd = "breathofsargeras",
	breathofsargeras_name = "Breath Of Sargeras Alert",
	breathofsargeras_desc = "Warns for Breath Of Sargeras",
	
	
	--is engage trigger, aura hits every 2 sec
	
	--every 2sec
	bar_unholyAura = "Unholy Aura",
	
	bar_shadowBoltCd = "Shadow Bolt CD",
	bar_shadowBoltCast = "Shadow Bolt Cast!",
	
	bar_breathOfSargerasCd = "Breath of Sargeras CD",
	bar_breathOfSargerasCast = "Breath of Sargeras Cast",
	msg_breathOfSargeras = "Breath of Sargeras - Decurse (Melee + Hunters only)",
	
	bar_breathOfSargerasAfflic = " Cursed",
	
	
	
	trigger_eyeOfNaxx = "The living are here!", --CHAT_MSG_MONSTER_YELL
	bar_eyeOfNaxx = "Eye of Naxxramas!"
	--trigger_eyeOfNaxxDead = "Eye of Naxxramas dies." --CHAT_MSG_COMBAT_HOSTILE_DEATH
} end )


L:RegisterTranslations("zhCN", function() return {
	cmd = "Atiesh",

	unholyaura_cmd = "unholyaura",
	unholyaura_name = "邪恶光环警报",
	unholyaura_desc = "邪恶光环时进行警告",

	shadowbolt_cmd = "shadowbolt",
	shadowbolt_name = "暗影箭警报",
	shadowbolt_desc = "暗影箭时进行警告",
	
	breathofsargeras_cmd = "breathofsargeras",
	breathofsargeras_name = "萨格拉斯之息警报",
	breathofsargeras_desc = "萨格拉斯之息时进行警告",
	
	
	--is engage trigger, aura hits every 2 sec
	
	--every 2sec
	bar_unholyAura = "邪恶光环",
	
	bar_shadowBoltCd = "暗影箭冷却",
	bar_shadowBoltCast = "施放暗影箭！",
	
	bar_breathOfSargerasCd = "萨格拉斯之息冷却",
	bar_breathOfSargerasCast = "施放萨格拉斯之息",
	msg_breathOfSargeras = "萨格拉斯之息 - 驱散（仅近战和猎人）",
	
	bar_breathOfSargerasAfflic = " 被诅咒",
	
	
	
	trigger_eyeOfNaxx = "这儿有活人！", --CHAT_MSG_MONSTER_YELL
	bar_eyeOfNaxx = "纳克萨玛斯之眼！",
	--trigger_eyeOfNaxxDead = "Eye of Naxxramas dies." --CHAT_MSG_COMBAT_HOSTILE_DEATH
	EyeofNaxxramas = "纳克萨玛斯之眼",
	Atiesh = "埃提耶什",
} end )
local timer = {
	unholyAura = 2,
	
	shadowBoltCd = {12.5,17.5}, --13-18 minus 0.5sec cast
	shadowBoltCast = 0.5,
	
	breathOfSargerasCd = {13,23}, --15-25 minus 2sec cast
	breathOfSargerasCast = 2,
	breathOfSargerasAfflic = 90,
	
	eyeOfNaxx = 7, --to be confirmed
}
local icon = {
	unholyAura = "spell_shadow_unholystrength",
	shadowBolt = "spell_shadow_shadowbolt",
	breathOfSargeras = "spell_shadow_metamorphosis",
	
	eyeOfNaxx = "inv_misc_shadowegg",
}
local color = {
	unholyAura = "Black",
	
	shadowBoltCd = "Blue",
	shadowBoltCast = "Magenta",
	
	breathOfSargerasCd = "Yellow",
	breathOfSargerasCast = "Orange",
	breathOfSargerasAfflic = "Red",
	
	eyeOfNaxx = "White",
}
local syncName = {
	unholyAura = "AtieshUnholyAura"..module.revision,
	shadowBolt = "AtieshShadowBolt"..module.revision,
	
	breathOfSargerasCast = "AtieshBreathOfSargerasCast"..module.revision,
	breathOfSargerasAfflic = "AtieshBreathOfSargerasAfflic"..module.revision,
	breathOfSargerasFade = "AtieshBreathOfSargerasFade"..module.revision,
	
	eyeOfNaxx = "EyeOfNaxx"..module.revision,
	eyeOfNaxxDead = "EyeOfNaxxDead"..module.revision,
}

function module:OnRegister()
	self:RegisterEvent("MINIMAP_ZONE_CHANGED")
end

function module:OnEnable()
	--self:RegisterEvent("CHAT_MSG_SAY", "Event") --Debug
	
	self:RegisterCombatLog("SPELL_AURA_APPLIED", "Unholy Aura", "UnholyAuraEvent")
	self:RegisterCombatLog("SPELL_DAMAGE", "Unholy Aura", "UnholyAuraHitEvent")
	self:RegisterCombatLog("SPELL_CAST_START", "Shadow Bolt", "ShadowBoltEvent")
	self:RegisterCombatLog("SPELL_CAST_START", "Breath of Sargeras", "BreathCastEvent")
	self:RegisterCombatLog({"SPELL_AURA_APPLIED", "SPELL_AURA_APPLIED_DOSE"}, "Breath of Sargeras", "BreathEvent")
	self:RegisterCombatLog("SPELL_AURA_REMOVED", "Breath of Sargeras", "BreathFadeEvent")
	self:RegisterCombatLog("UNIT_DIED", nil, "UnitDied")
	
	
	
	
	
	self:RegisterEvent("CHAT_MSG_MONSTER_YELL") --trigger_eyeOfNaxx
	
	self:ThrottleSync(1, syncName.unholyAura)
	self:ThrottleSync(5, syncName.shadowBolt)
	
	self:ThrottleSync(5, syncName.breathOfSargerasCast)
	self:ThrottleSync(0, syncName.breathOfSargerasAfflic)
	self:ThrottleSync(0, syncName.breathOfSargerasFade)
	
	self:ThrottleSync(3, syncName.eyeOfNaxx)
	self:ThrottleSync(3, syncName.eyeOfNaxxDead)
end

function module:OnSetup()
	self.started = nil
	
end

function module:OnEngage()	
	if self.db.profile.unholyaura then
		self:Bar(L["bar_unholyAura"], timer.unholyAura, icon.unholyAura, true, color.unholyAura)
	end
	
	if self.db.profile.breathofsargeras then
		self:IntervalBar(L["bar_breathOfSargerasCd"], timer.breathOfSargerasCd[1], timer.breathOfSargerasCd[2], icon.breathOfSargeras, true, color.breathOfSargerasCd)
	end
end

function module:OnDisengage()
end

function module:MINIMAP_ZONE_CHANGED(msg)
	if GetMinimapZoneText() == "Elders' Square" and not self.core:IsModuleActive(module.translatedName) then
		self.core:EnableModule(module.translatedName)
	end
end

function module:CHAT_MSG_MONSTER_YELL(msg)
	if msg == L["trigger_eyeOfNaxx"] then
		self:Sync(syncName.eyeOfNaxx)
	end
end

-- UNIT_DIED: the Eye of Naxxramas (Atiesh's own death comes from the core)
function module:UnitDied(ev)	
	if ev.destName == "Eye of Naxxramas" then
		self:Sync(syncName.eyeOfNaxxDead)
	
	end
end

-- combat log handlers; ev is described at RegisterCombatLog in Core.lua
function module:ShadowBoltEvent(ev)
	if ev.sourceName == self.translatedName then
		self:Sync(syncName.shadowBolt)
	end
end

function module:BreathCastEvent(ev)
	if ev.sourceName == self.translatedName then
		self:Sync(syncName.breathOfSargerasCast)
	end
end

-- Atiesh gaining Unholy Aura is the pull
function module:UnholyAuraEvent(ev)
	if ev.destName == self.translatedName then
		module:SendEngageSync()
	end
end

function module:UnholyAuraHitEvent(ev)
	if ev.sourceName == self.translatedName then
		self:Sync(syncName.unholyAura)
	end
end

-- Breath of Sargeras on you matters for classes with little or no mana
function module:BreathEvent(ev)
	if not (ev.destGUID and ev.destGUID == UnitGUID("player")) then
		return
	end
	local class = BigWigs:PlayerClass()
	if class == "WARRIOR" or class == "ROGUE" or class == "HUNTER" then
		self:Sync(syncName.breathOfSargerasAfflic .. " " .. UnitName("Player"))
	elseif (class == "PALADIN" or class == "SHAMAN" or class == "DRUID") and UnitManaMax("Player") < 5000 then
		self:Sync(syncName.breathOfSargerasAfflic .. " " .. UnitName("Player"))
	end
end

function module:BreathFadeEvent(ev)
	if ev.destName and BigWigs:IsGroupMember(ev.destFlags) then
		self:Sync(syncName.breathOfSargerasFade .. " " .. ev.destName)
	end
end


function module:BigWigs_RecvSync(sync, rest, nick)
	if sync == syncName.unholyAura and self.db.profile.unholyaura then
		self:UnholyAura()
	
	elseif sync == syncName.shadowBolt and self.db.profile.shadowbolt then
		self:ShadowBolt()
		
	elseif sync == syncName.breathOfSargerasCast and self.db.profile.breathofsargeras then
		self:BreathOfSargerasCast()
		
	elseif sync == syncName.breathOfSargerasAfflic and rest and self.db.profile.breathofsargeras then
		self:BreathOfSargerasAfflic(rest)
	elseif sync == syncName.breathOfSargerasFade and rest and self.db.profile.breathofsargeras then
		self:BreathOfSargerasFade(rest)
		
	elseif sync == syncName.eyeOfNaxx then
		self:EyeOfNaxx()
	elseif sync == syncName.eyeOfNaxxDead then
		self:EyeOfNaxxDead()
	end
end


function module:UnholyAura()
	self:RemoveBar(L["bar_unholyAura"])
	
	self:Bar(L["bar_unholyAura"], timer.unholyAura, icon.unholyAura, true, color.unholyAura)
end

function module:ShadowBolt()
	self:RemoveBar(L["bar_shadowBoltCd"])
	
	self:Bar(L["bar_shadowBoltCast"], timer.shadowBoltCast, icon.shadowBolt, true, color.shadowBoltCast)
	
	self:DelayedIntervalBar(timer.shadowBoltCast, L["bar_shadowBoltCd"], timer.shadowBoltCd[1], timer.shadowBoltCd[2], icon.shadowBolt, true, color.shadowBoltCd)
end

function module:BreathOfSargerasCast()
	self:RemoveBar(L["bar_breathOfSargerasCd"])
	
	self:Bar(L["bar_breathOfSargerasCast"], timer.breathOfSargerasCast, icon.breathOfSargeras, true, color.breathOfSargerasCast)
	
	self:DelayedIntervalBar(timer.breathOfSargerasCast, L["bar_breathOfSargerasCd"], timer.breathOfSargerasCd[1], timer.breathOfSargerasCd[2], icon.breathOfSargeras, true, color.breathOfSargerasCd)
	
	if BigWigs:PlayerClass() == "DRUID" or BigWigs:PlayerClass() == "MAGE" then
		self:DelayedMessage(timer.breathOfSargerasCast, L["msg_breathOfSargeras"], "Important", false, nil, false)
	end
end

function module:BreathOfSargerasAfflic(rest)	
	self:Bar(rest..L["bar_breathOfSargerasAfflic"], timer.breathOfSargerasAfflic, icon.breathOfSargeras, true, color.breathOfSargerasAfflic)
	
	if BigWigs:PlayerClass() == "DRUID" or BigWigs:PlayerClass() == "MAGE" then
		self:WarningSign(icon.breathOfSargeras, 1)
	end
end

function module:BreathOfSargerasFade(rest)
	self:RemoveBar(rest..L["bar_breathOfSargerasAfflic"])
end

function module:EyeOfNaxx()
	self:Bar(L["bar_eyeOfNaxx"], timer.eyeOfNaxx, icon.eyeOfNaxx, true, color.eyeOfNaxx)
	self:WarningSign(icon.eyeOfNaxx, timer.eyeOfNaxx)
	self:Sound("Beware")
end

function module:EyeOfNaxxDead()
	self:RemoveBar(L["bar_eyeOfNaxx"])
	
	self:RemoveWarningSign(icon.eyeOfNaxx)
end
