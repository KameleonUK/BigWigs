local module, L = BigWigs:ModuleDeclaration("Warchief Rend Blackhand", "Blackrock Spire")

local gyth = AceLibrary("Babble-Boss-2.2")["Gyth"]
local rend = AceLibrary("Babble-Boss-2.2")["Warchief Rend Blackhand"]

module.revision = 30041
module.combatLog = true -- triggers come from the combat log; boss death from UNIT_DIED
module.enabletrigger = {gyth, rend}
module.toggleoptions = {"flamebreath", "freeze", "dismount", "whirlwind", "enrage", -1, "waves", "bosskill"}
module.zonename = {
	AceLibrary("AceLocale-2.2"):new("BigWigs")["Blackrock Spire"],
	AceLibrary("Babble-Zone-2.2")["Blackrock Spire"],
}
--module.zonename = {
--	AceLibrary("AceLocale-2.2"):new("BigWigs")["Outdoor Raid Bosses Zone"],
--	AceLibrary("Babble-Zone-2.2")["Blackrock Spire"],
--	AceLibrary("Babble-Zone-2.2")["Upper Blackrock Spire"],
--}

L:RegisterTranslations("enUS", function() return {
	cmd = "Gyth",
	
	flamebreath_cmd = "flamebreath",
	flamebreath_name = "Flamebreath",
	flamebreath_desc = "Warn for Flamebreath.",
	
	freeze_cmd = "freeze",
	freeze_name = "Freeze",
	freeze_desc = "Prompts group to dispel your Freeze.",
	
	dismount_cmd = "dismount",
	dismount_name = "Dismount",
	dismount_desc = "Warn when Rend dismounts Gyth.",
	
	whirlwind_cmd = "whirlwind",
	whirlwind_name = "Whirlwind",
	whirlwind_desc = "Timer for Rend Whirlwind.",
	
	enrage_cmd = "enrage",
	enrage_name = "Enrage",
	enrage_desc = "Prompts Enrage.",
	
	waves_cmd = "waves",
	waves_name = "Waves",
	waves_desc = "Warn for Waves.",
	
	
	
	bar_flamebreathCd = "Casting Flamebreath CD",
	bar_flamebreathCast = "Flamebreath",
	
	msg_freeze = "Dispel freeze!",
	
	msg_dismount = "Rend has dismounted!",
	
	bar_whirlwindCd = "Whirlwind CD",
	bar_whirlwindCast = "Whirlwind!",
	
	msg_enrage = "Rend Enraged!",
	
	trigger_engage = "Excellent... it would appear as if the meddlesome insects have arrived just in time to feed my legion. Welcome, mortals!",--CHAT_MSG_MONSTER_YELL
	trigger_bossNext = "THIS CANNOT BE!!! Rend, deal with these insects.",--CHAT_MSG_MONSTER_YELL
	
	bar_beforeWave1 = "Waves start",
	bar_beforeWave2 = "Wave 2/7 starts",
	bar_beforeWave3 = "Wave 3/7 starts",
	bar_beforeWave4 = "Wave 4/7 starts",
	bar_beforeWave5 = "Wave 5/7 starts",
	bar_beforeWave6 = "Wave 6/7 starts",
	bar_beforeWave7 = "Wave 7/7 starts",
	bar_beforeWaveBoss = "Gyth",
	
	bar_waves1 = "Wave 1/7",
	bar_waves2 = "Wave 2/7",
	bar_waves3 = "Wave 3/7",
	bar_waves4 = "Wave 4/7",
	bar_waves5 = "Wave 5/7",
	bar_waves6 = "Wave 6/7",
	bar_waves7 = "Wave 7/7 - Boss next!",
} end )

local bwRendWaves = 0

local bwWhelpDead = 0
local bwSpawnDead = 0
local bwHandlerDead = 0

local bwWaveWhelpTotal = 0
local bwWaveSpawnTotal = 0
local bwWaveHandlerTotal = 0

local rendDead = nil
local gythDead = nil


L:RegisterTranslations("zhCN", function() return {
	-- Wind汉化修复Turtle-WOW中文数据
	-- Last update: 2024-06-22
	cmd = "Gyth",
	
	flamebreath_cmd = "flamebreath",
    flamebreath_name = "烈焰吐息",
    flamebreath_desc = "烈焰吐息出现时进行警告",
	
	freeze_cmd = "freeze",
    freeze_name = "冰冻",
    freeze_desc = "提示团队驱散你的冰冻效果。",
	
	dismount_cmd = "dismount",
    dismount_name = "下马",
    dismount_desc = "当雷德下马时进行警告",
	
	whirlwind_cmd = "whirlwind",
    whirlwind_name = "旋风斩",
    whirlwind_desc = "雷德旋风斩的计时器。",
	
	enrage_cmd = "enrage",
    enrage_name = "激怒",
    enrage_desc = "激怒提示。",
	
	waves_cmd = "waves",
    waves_name = "波次",
    waves_desc = "波次警告。",
	
	
	
    bar_flamebreathCd = "烈焰吐息冷却",
    bar_flamebreathCast = "烈焰吐息",
	
    msg_freeze = "驱散冰冻！",
	
    msg_dismount = "雷德已经下马！",
	
    bar_whirlwindCd = "旋风斩冷却",
    bar_whirlwindCast = "旋风斩！",
	
    msg_enrage = "雷德激怒了！",
	
	trigger_engage = "Excellent... it would appear as if the meddlesome insects have arrived just in time to feed my legion. Welcome, mortals!",--CHAT_MSG_MONSTER_YELL
	trigger_bossNext = "THIS CANNOT BE!!! Rend, deal with these insects.",--CHAT_MSG_MONSTER_YELL
	
    bar_beforeWave1 = "波次开始",
    bar_beforeWave2 = "波次 2/7 开始",
    bar_beforeWave3 = "波次 3/7 开始",
    bar_beforeWave4 = "波次 4/7 开始",
    bar_beforeWave5 = "波次 5/7 开始",
    bar_beforeWave6 = "波次 6/7 开始",
    bar_beforeWave7 = "波次 7/7 开始",
    bar_beforeWaveBoss = "Gyth",

    bar_waves1 = "波次 1/7",
    bar_waves2 = "波次 2/7",
    bar_waves3 = "波次 3/7",
    bar_waves4 = "波次 4/7",
    bar_waves5 = "波次 5/7",
    bar_waves6 = "波次 6/7",
    bar_waves7 = "波次 7/7 - 下一个是Boss！",
    c_chromaticwhelp = "多彩雏龙",
    c_chromaticdragonspawn = "多彩龙人",
    c_blackhanddragonhandler = "黑手驭龙者",
} end )
local timer = {
	beforeWave1 = 13.5,
	beforeWave2 = 40,
	beforeWave3 = 42,
	beforeWave4 = 38,
	beforeWave5 = 38,
	beforeWave6 = 39,
	beforeWave7 = 35,
	beforeWaveBoss = 36.5,
	
	waves = 600,--need data
	
	firstFlamebreath = 8,
	flamebreathCd = {8,18},--minus 2 for flamebreathCast delay, saw 12, 14
	flamebreathCast = 2,
	whirlwindCast = 1.9,
	whirlwindCd = 9.6,--from Kronos, need data
}
local icon = {
	waves = "Inv_Misc_Pocketwatch_01",
	flamebreath = "Spell_fire_fire",
	freeze = "spell_frost_glacier",
	whirlwind = "ability_whirlwind",
	enrage = "spell_shadow_unholyfrenzy",
}
local color = {
	waves = "White",
	flameBreathCd = "Black",
	flameBreathCast = "Red",
	whirlwindCd = "White",
	whirlwindCast = "Blue",
}
local syncName = {
	flamebreath = "rendFlamebreath"..module.revision,
	freeze = "rendFreeze"..module.revision,
	dismount = "rendDismount"..module.revision,
	whirlwind = "rendWhirlwind"..module.revision,
	enrage = "rendEnrage"..module.revision,
	
	rendDead = "rendRendDead"..module.revision,
	gythDead = "rendGythDead"..module.revision,
	allDead = "rendAllDead"..module.revision,
	
	waves = "rendWaves"..module.revision,
}

function module:OnEnable()
	--self:RegisterEvent("CHAT_MSG_SAY", "Event")--debug
	self:RegisterCombatLog("SPELL_CAST_START", "Flame Breath", "FlameBreathEvent")
	self:RegisterCombatLog("SPELL_AURA_APPLIED", "Freeze", "FreezeEvent")
	self:RegisterCombatLog("SPELL_CAST_SUCCESS", "Summon Rend Blackhand", "DismountEvent")
	self:RegisterCombatLog("SPELL_AURA_APPLIED", "Whirlwind", "WhirlwindEvent")
	self:RegisterCombatLog("SPELL_AURA_APPLIED", "Enrage", "EnrageEvent")
	self:RegisterCombatLog("UNIT_DIED", nil, "UnitDied")
	
	
	

	self:RegisterEvent("CHAT_MSG_MONSTER_YELL")--trigger_engage, trigger_bossNext

	self:ThrottleSync(2, syncName.flamebreath)
	self:ThrottleSync(2, syncName.freeze)
	self:ThrottleSync(2, syncName.dismount)
	self:ThrottleSync(2, syncName.whirlwind)
	self:ThrottleSync(2, syncName.enrage)
	
	self:ThrottleSync(2, syncName.rendDead)
	self:ThrottleSync(2, syncName.gythDead)
	self:ThrottleSync(2, syncName.allDead)
	
	self:ThrottleSync(2, syncName.waves)
end

function module:OnSetup()
	rendDead = nil
	gythDead = nil
end

function module:OnEngage()
	bwRendWaves = 0

	bwWhelpDead = 0
	bwSpawnDead = 0
	bwHandlerDead = 0

	bwWaveWhelpTotal = 0
	bwWaveSpawnTotal = 0
	bwWaveHandlerTotal = 0

	rendDead = nil
	gythDead = nil

	if self.db.profile.waves then
		self:Sync(syncName.waves)
	end
end

function module:OnDisengage()
end

function module:CheckForWipe()
end

function module:OnRegister()
	self:RegisterEvent("MINIMAP_ZONE_CHANGED")
end

function module:MINIMAP_ZONE_CHANGED(msg)
	if GetMinimapZoneText() ~= "Blackrock Stadium" or self.core:IsModuleActive(module.translatedName) then
		return
	end

	self.core:EnableModule(module.translatedName)
end

function module:CHAT_MSG_MONSTER_YELL(msg)
	if msg == L["trigger_engage"] then
		module:SendEngageSync()
		
	elseif msg == L["trigger_bossNext"] then
		bwRendWaves = 8
		self:Sync(syncName.waves)
	end
end

-- UNIT_DIED: Gyth, Rend and the wave adds (the kill itself comes from the core)
function module:UnitDied(ev)
	if ev.destName == gyth then
		self:Sync(syncName.gythDead)
	elseif ev.destName == rend then
		self:Sync(syncName.rendDead)
		
	elseif ev.destName == "Chromatic Whelp" then
		if self.db.profile.waves then
			bwWhelpDead = bwWhelpDead + 1
			if bwWhelpDead == bwWaveWhelpTotal and bwSpawnDead == bwWaveSpawnTotal and bwHandlerDead == bwWaveHandlerTotal then
				self:Sync(syncName.waves)
			end
		end
	elseif ev.destName == "Chromatic Dragonspawn" then
		if self.db.profile.waves then
			bwSpawnDead = bwSpawnDead + 1
			if bwWhelpDead == bwWaveWhelpTotal and bwSpawnDead == bwWaveSpawnTotal and bwHandlerDead == bwWaveHandlerTotal then
				self:Sync(syncName.waves)
			end
		end
	elseif ev.destName == "Blackhand Dragon Handler" then
		if self.db.profile.waves then
			bwHandlerDead = bwHandlerDead + 1
			if bwWhelpDead == bwWaveWhelpTotal and bwSpawnDead == bwWaveSpawnTotal and bwHandlerDead == bwWaveHandlerTotal then
				self:Sync(syncName.waves)
			end
		end
	end
end

-- combat log handlers; ev is described at RegisterCombatLog in Core.lua
function module:FlameBreathEvent(ev)
	if ev.sourceName == gyth then
		self:Sync(syncName.flamebreath)
	end
end

function module:FreezeEvent(ev)
	if BigWigs:IsGroupMember(ev.destFlags) then
		self:Sync(syncName.freeze)
	end
end

function module:DismountEvent(ev)
	if ev.sourceName == gyth then
		self:Sync(syncName.dismount)
	end
end

function module:WhirlwindEvent(ev)
	if ev.destName == rend then
		self:Sync(syncName.whirlwind)
	end
end

function module:EnrageEvent(ev)
	if ev.destName == rend then
		self:Sync(syncName.enrage)
	end
end

function module:BigWigs_RecvSync(sync, rest, nick)
	if sync == syncName.flamebreath and self.db.profile.flamebreath then
		self:Flamebreath()
		
	elseif sync == syncName.freeze and self.db.profile.freeze then
		self:Freeze()
		
	elseif sync == syncName.dismount and self.db.profile.dismount then
		self:Dismount()
		
	elseif sync == syncName.whirlwind and self.db.profile.whirlwind then
		self:Whirlwind()
		
	elseif sync == syncName.enrage and self.db.profile.enrage then
		self:Enrage()
		
	elseif sync == syncName.gythDead then
		self:GythDead()
	elseif sync == syncName.rendDead then
		self:RendDead()
	elseif sync == syncName.allDead then
		self:AllDead()
		
	elseif sync == syncName.waves and self.db.profile.waves then
		self:Waves()
	end
end

function module:Flamebreath()
	self:RemoveBar(L["bar_flamebreathCd"])
	self:Bar(L["bar_flamebreathCast"], timer.flamebreathCast, icon.flamebreath, true, color.flameBreathCast)
	self:DelayedIntervalBar(timer.flamebreathCast, L["bar_flamebreathCd"], timer.flamebreathCd[1], timer.flamebreathCd[2], icon.flamebreath, true, color.flameBreathCd)
end

function module:Freeze()
	self:Message(L["msg_freeze"], "Urgent", false, nil, false)
	
	if BigWigs:PlayerClass() == "PRIEST" then
		self:WarningSign(icon.freeze, 1)
		self:Sound("Info")
	elseif BigWigs:PlayerClass() == "PALADIN" then
		self:WarningSign(icon.freeze, 1)
		self:Sound("Info")
	end
end

function module:Dismount()
	self:Message(L["msg_dismount"], "Important", false, nil, false)
	self:Sound("Beware")
	
	-- mark Rend Square (raid leader or officer), without changing target when a token shows him
	BigWigs:MarkUnit("Warchief Rend Blackhand", 6)
end

function module:Whirlwind()
	self:RemoveBar(L["bar_whirlwindCd"])
	self:Bar(L["bar_whirlwindCast"], timer.whirlwindCast, icon.whirlwind, true, color.whirlwindCast)
	self:DelayedBar(timer.whirlwindCast, L["bar_whirlwindCd"], timer.whirlwindCd, icon.whirlwind, true, color.whirlwindCd)
end

function module:Enrage()
	self:Message(L["msg_enrage"], "Important", false, nil, false)
	self:WarningSign(icon.enrage, 0.7)
end

function module:GythDead()
	self:RemoveBar(L["bar_flamebreathCd"])
	gythDead = true
	if gythDead and rendDead then
		self:Sync(syncName.allDead)
	end
end

function module:RendDead()
	rendDead = true
	if gythDead and rendDead then
		self:Sync(syncName.allDead)
	end
end

function module:AllDead()
	self:SendBossDeathSync()
end

function module:Waves()
	bwWhelpDead = 0
	bwSpawnDead = 0
	bwHandlerDead = 0
	
	if bwRendWaves == 0 then
		self:Bar(L["bar_beforeWave1"], timer.beforeWave1, icon.waves, true, color.waves)
			bwRendWaves = 1
			self:DelayedSync(timer.beforeWave1, syncName.waves)
		return
		
	elseif bwRendWaves == 1 then
		self:RemoveBar(L["bar_beforeWave1"])
		self:Bar(L["bar_waves1"], timer.waves, icon.waves, true, color.waves)
			bwWaveWhelpTotal = 3
			bwWaveSpawnTotal = 1
			bwWaveHandlerTotal = 0
			bwRendWaves = 2
		return
		
	elseif bwRendWaves == 2 then
		self:RemoveBar(L["bar_waves1"])
		self:Bar(L["bar_beforeWave2"], timer.beforeWave2, icon.waves, true, color.waves)
		self:DelayedBar(timer.beforeWave2,L["bar_waves2"], timer.waves, icon.waves, true, color.waves)
			bwWaveWhelpTotal = 3
			bwWaveSpawnTotal = 1
			bwWaveHandlerTotal = 0
			bwRendWaves = 3
		return
		
	elseif bwRendWaves == 3 then
		self:RemoveBar(L["bar_waves2"])
		self:Bar(L["bar_beforeWave3"], timer.beforeWave3, icon.waves, true, color.waves)
		self:DelayedBar(timer.beforeWave3,L["bar_waves3"], timer.waves, icon.waves, true, color.waves)
			bwWaveWhelpTotal = 2
			bwWaveSpawnTotal = 1
			bwWaveHandlerTotal = 1
			bwRendWaves = 4
		return
		
	elseif bwRendWaves == 4 then
		self:RemoveBar(L["bar_waves3"])
		self:Bar(L["bar_beforeWave4"], timer.beforeWave4, icon.waves, true, color.waves)
		self:DelayedBar(timer.beforeWave4,L["bar_waves4"], timer.waves, icon.waves, true, color.waves)
			bwWaveWhelpTotal = 2
			bwWaveSpawnTotal = 1
			bwWaveHandlerTotal = 1
			bwRendWaves = 5
		return
		
	elseif bwRendWaves == 5 then
		self:RemoveBar(L["bar_waves4"])
		self:Bar(L["bar_beforeWave5"], timer.beforeWave5, icon.waves, true, color.waves)
		self:DelayedBar(timer.beforeWave5,L["bar_waves5"], timer.waves, icon.waves, true, color.waves)
			bwWaveWhelpTotal = 3
			bwWaveSpawnTotal = 1
			bwWaveHandlerTotal = 1
			bwRendWaves = 6
		return
		
	elseif bwRendWaves == 6 then
		self:RemoveBar(L["bar_waves5"])
		self:Bar(L["bar_beforeWave6"], timer.beforeWave6, icon.waves, true, color.waves)
		self:DelayedBar(timer.beforeWave6,L["bar_waves6"], timer.waves, icon.waves, true, color.waves)
			bwWaveWhelpTotal = 2
			bwWaveSpawnTotal = 2
			bwWaveHandlerTotal = 1
			bwRendWaves = 7
		return
		
	elseif bwRendWaves == 7 then
		self:RemoveBar(L["bar_waves6"])
		self:Bar(L["bar_beforeWave7"], timer.beforeWave7, icon.waves, true, color.waves)
		self:DelayedBar(timer.beforeWave7,L["bar_waves7"], timer.waves, icon.waves, true, color.waves)
			bwWaveWhelpTotal = 0--2
			bwWaveSpawnTotal = 0--2
			bwWaveHandlerTotal = 0--1
			bwRendWaves = 9--8
		return
		
	elseif bwRendWaves == 8 then
		self:RemoveBar(L["bar_waves7"])
		self:Bar(L["bar_beforeWaveBoss"], timer.beforeWaveBoss, icon.waves, true, color.waves)
		self:DelayedBar(timer.beforeWaveBoss, L["bar_flamebreathCd"], timer.firstFlamebreath, icon.flamebreath, true, color.flamebreathCd)
		return
	end
end
