local module, L = BigWigs:ModuleDeclaration("Time-Lord Epochronos", "The Black Morass")

module.revision = 30035
module.combatLog = true -- triggers come from the combat log; boss death from UNIT_DIED
module.enabletrigger = module.translatedName
module.toggleoptions = { "sandbreath", "banish", "dnd", "devouringplague", "deathcoil", "bosskill" }
module.zonename = {
	AceLibrary("AceLocale-2.2"):new("BigWigs")["The Black Morass"],
	AceLibrary("Babble-Zone-2.2")["The Black Morass"],
}

L:RegisterTranslations("enUS", function()
	return {
		cmd = "TimeLordEpochronos",

		sandbreath_cmd = "sandbreath",
		sandbreath_name = "Sand Breath Alert",
		sandbreath_desc = "Warn for Sand Breath",

		banish_cmd = "banish",
		banish_name = "Banish Alert",
		banish_desc = "Warns for Banish",

		dnd_cmd = "dnd",
		dnd_name = "Death & Decay Alert",
		dnd_desc = "Warns for Death & Decay",

		devouringplague_cmd = "devouringplague",
		devouringplague_name = "Devouring Plague Alert",
		devouringplague_desc = "Warns for Devouring Plague",

		deathcoil_cmd = "deathcoil",
		deathcoil_name = "Death Coil Alert",
		deathcoil_desc = "Warns for Death Coil",


		trigger_engage = "Time moves in our favor, your intrusion ends here!", --CHAT_MSG_MONSTER_YELL

		bar_sandBreathCast = "Sand Breath Cast",
		bar_sandBreathCd = "Sand Breath CD",

		bar_banish = "Banish",
		msg_banish = "Kill the Spawned Mini-Boss!",

		bar_dndCast = "Casting Death & Decay",
		msg_dndCast = "Casting Death & Decay, Interrupt!",

		--to be confirmed

		bar_devouringPlague = " Devouring Plague",

		bar_deathCoil = " Death Coil",

		--Lady Vashj -> Thunderstorm Cloud -> CLOG
	}
end)


L:RegisterTranslations("zhCN", function() return {
	-- Wind汉化修复Turtle-WOW中文数据
	-- Last update: 2024-06-22
    cmd = "TimeLordEpochronos",

    sandbreath_cmd = "sandbreath",
    sandbreath_name = "沙尘之息警报",
    sandbreath_desc = "沙尘之息出现时进行警告",
    
    banish_cmd = "banish",
    banish_name = "放逐警报",
    banish_desc = "放逐出现时进行警告",
    
    dnd_cmd = "dnd",
    dnd_name = "死亡凋零警报",
    dnd_desc = "死亡凋零出现时进行警告",
    
    devouringplague_cmd = "devouringplague",
    devouringplague_name = "噬灵瘟疫警报",
    devouringplague_desc = "噬灵瘟疫出现时进行警告",
    
    deathcoil_cmd = "deathcoil",
    deathcoil_name = "死亡缠绕警报",
    deathcoil_desc = "死亡缠绕出现时进行警告",
    
    
    trigger_engage = "Time moves in our favor, your intrusion ends here!",--CHAT_MSG_MONSTER_YELL
    
    bar_sandBreathCast = "正在施放沙尘之息",
    bar_sandBreathCd = "沙尘之息冷却",
    
    bar_banish = "放逐",
    msg_banish = "击杀出现的小型Boss！",
    
    bar_dndCast = "正在施放死亡凋零",
    msg_dndCast = "正在施放死亡凋零，打断！",
    
    --to be confirmed
    
    bar_devouringPlague = "噬灵瘟疫",
    
    bar_deathCoil = "死亡缠绕",
    
    --Lady Vashj -> Thunderstorm Cloud -> CLOG
    you = "you",
} end )
local timer = {
	sandBreathCast = 2,
	sandBreathCd = 13,
	banish = 30,
	dndCast = 3,
	devouringPlague = 30, --to be confirmed
	deathCoil = 3,
}
local icon = {
	sandBreath = "spell_fire_windsofwoe",
	banish = "spell_shadow_cripple",
	dndCast = "spell_shadow_deathanddecay",
	devouringPlague = "spell_shadow_shadetruesight",
	deathCoil = "spell_shadow_deathcoil",
}
local color = {
	sandBreathCast = "Red",
	sandBreathCd = "White",
	banish = "Black",
	dndCast = "Red",
	devouringPlague = "Blue",
	deathCoil = "Green",
}
local syncName = {
	sandBreath = "TimeLordEpochronosSandBreath" .. module.revision,
	banish = "TimeLordEpochronosBanish" .. module.revision,
	banishFade = "TimeLordEpochronosBanishFade" .. module.revision,
	dndCast = "TimeLordEpochronosDndCast" .. module.revision,
	devouringPlague = "TimeLordEpochronosDevouringPlague" .. module.revision,
	devouringPlagueFade = "TimeLordEpochronosDevouringPlagueFade" .. module.revision,
	deathCoil = "TimeLordEpochronosDeathCoil" .. module.revision,
	deathCoilFade = "TimeLordEpochronosDeathCoilFade" .. module.revision,
}

function module:OnEnable()
	--self:RegisterEvent("CHAT_MSG_SAY", "Event")--Debug

	self:RegisterCombatLog("SPELL_CAST_START", "Sand Breath", "SandBreathEvent")
	self:RegisterCombatLog("SPELL_AURA_APPLIED", "Banish", "BanishEvent")
	self:RegisterCombatLog("SPELL_AURA_REMOVED", "Banish", "BanishFadeEvent")
	self:RegisterCombatLog("SPELL_CAST_START", "Death & Decay", "DndCastEvent")
	self:RegisterCombatLog("SPELL_PERIODIC_DAMAGE", "Death & Decay", "DndDamageEvent")
	self:RegisterCombatLog("SPELL_AURA_APPLIED", "Devouring Plague", "DevouringPlagueEvent")
	self:RegisterCombatLog("SPELL_AURA_REMOVED", "Devouring Plague", "DevouringPlagueFadeEvent")
	self:RegisterCombatLog("SPELL_AURA_APPLIED", "Death Coil", "DeathCoilEvent")
	self:RegisterCombatLog("SPELL_AURA_REMOVED", "Death Coil", "DeathCoilFadeEvent")




	self:RegisterEvent("CHAT_MSG_MONSTER_YELL")--trigger_engage

	self:ThrottleSync(5, syncName.sandBreath)
	self:ThrottleSync(5, syncName.banish)
	self:ThrottleSync(5, syncName.banishFade)
	self:ThrottleSync(5, syncName.dndCast)
	self:ThrottleSync(3, syncName.devouringPlague)
	self:ThrottleSync(3, syncName.devouringPlagueFade)
	self:ThrottleSync(3, syncName.deathCoil)
	self:ThrottleSync(3, syncName.deathCoilFade)
end

function module:OnSetup()
	self.started = nil
end

function module:OnEngage()
end

function module:OnDisengage()
end

function module:CHAT_MSG_MONSTER_YELL(msg, sender)
	if msg == L["trigger_engage"] then
		module:SendEngageSync()
	end
end

-- combat log handlers; ev is described at RegisterCombatLog in Core.lua
function module:SandBreathEvent(ev)
	if ev.sourceName == self.translatedName then
		self:Sync(syncName.sandBreath)
	end
end

function module:BanishEvent(ev)
	if ev.destName == self.translatedName then
		self:Sync(syncName.banish)
	end
end

function module:BanishFadeEvent(ev)
	if ev.destName == self.translatedName then
		self:Sync(syncName.banishFade)
	end
end

function module:DndCastEvent(ev)
	if ev.sourceName == "Echo of the Lich King" then
		self:Sync(syncName.dndCast)
	end
end

-- standing in Death & Decay
function module:DndDamageEvent(ev)
	if ev.destGUID and ev.destGUID == UnitGUID("player") then
		self:DndDamage()
	end
end

function module:DevouringPlagueEvent(ev)
	if ev.destName and BigWigs:IsGroupMember(ev.destFlags) then
		self:Sync(syncName.devouringPlague .. " " .. ev.destName)
	end
end

function module:DevouringPlagueFadeEvent(ev)
	if ev.destName and BigWigs:IsGroupMember(ev.destFlags) then
		self:Sync(syncName.devouringPlagueFade .. " " .. ev.destName)
	end
end

function module:DeathCoilEvent(ev)
	if ev.destName and BigWigs:IsGroupMember(ev.destFlags) then
		self:Sync(syncName.deathCoil .. " " .. ev.destName)
	end
end

function module:DeathCoilFadeEvent(ev)
	if ev.destName and BigWigs:IsGroupMember(ev.destFlags) then
		self:Sync(syncName.deathCoilFade .. " " .. ev.destName)
	end
end

function module:BigWigs_RecvSync(sync, rest, nick)
	if sync == syncName.sandBreath and self.db.profile.sandbreath then
		self:SandBreath()
	elseif sync == syncName.banish and self.db.profile.banish then
		self:Banish()
	elseif sync == syncName.banishFade and self.db.profile.banish then
		self:BanishFade()
	elseif sync == syncName.dndCast and self.db.profile.dnd then
		self:DndCast()
	elseif sync == syncName.devouringPlague and rest and self.db.profile.devouringplague then
		self:DevouringPlague(rest)
	elseif sync == syncName.devouringPlagueFade and rest and self.db.profile.devouringplague then
		self:DevouringPlagueFade(rest)
	elseif sync == syncName.deathCoil and rest and self.db.profile.deathcoil then
		self:DeathCoil(rest)
	elseif sync == syncName.deathCoilFade and rest and self.db.profile.deathcoil then
		self:DeathCoilFade(rest)
	end
end

function module:SandBreath()
	self:RemoveBar(L["bar_sandBreathCd"])
	self:Bar(L["bar_sandBreathCast"], timer.sandBreathCast, icon.sandBreath, true, color.sandBreathCast)
	self:DelayedBar(timer.sandBreathCast, L["bar_sandBreathCd"], timer.sandBreathCd, icon.sandBreath, true, color.sandBreathCd)
end

function module:Banish()
	self:Bar(L["bar_banish"], timer.banish, icon.banish, true, color.banish)
	self:Message(L["msg_banish"], "Positive", false, nil, false)
	self:RemoveBar(L["bar_sandBreathCast"])
	self:RemoveBar(L["bar_sandBreathCd"])
	self:CancelDelayedBar(L["bar_sandBreathCd"])
end

function module:BanishFade()
	self:RemoveBar(L["bar_banish"])
end

function module:DndCast()
	self:Bar(L["bar_dndCast"], timer.dndCast, icon.dndCast, true, color.dndCast)
	self:Message(L["msg_dndCast"], "Urgent", false, nil, false)
	self:Sound("Info")
end

function module:DndDamage()
	self:WarningSign(icon.dndCast, 0.7)
	self:Sound("Info")
end

function module:DevouringPlague(rest)
	self:Bar(rest .. L["bar_devouringPlague"], timer.devouringPlague, icon.devouringPlague, true, color.devouringPlague)
end

function module:DevouringPlagueFade(rest)
	self:RemoveBar(rest .. L["bar_devouringPlague"])
end

function module:DeathCoil(rest)
	self:Bar(rest .. L["bar_deathCoil"], timer.deathCoil, icon.deathCoil, true, color.deathCoil)
end

function module:DeathCoilFade(rest)
	self:RemoveBar(rest .. L["bar_deathCoil"])
end
