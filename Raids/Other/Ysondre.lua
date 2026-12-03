
local module, L = BigWigs:ModuleDeclaration("Ysondre", "Ashenvale")

module.revision = 30087
module.combatLog = true -- triggers come from the combat log; boss death from UNIT_DIED
module.enabletrigger = module.translatedName
module.toggleoptions = {"tailsweep", "dreamfog", "noxiousbreath", -1, "lightningwave", "summon", -1, "curseofthorns", "silence", "bosskill"}
module.zonename = {
	AceLibrary("AceLocale-2.2"):new("BigWigs")["Outdoor Raid Bosses Zone"],
	AceLibrary("Babble-Zone-2.2")["Ashenvale"],
	AceLibrary("Babble-Zone-2.2")["Duskwood"],
	AceLibrary("Babble-Zone-2.2")["The Hinterlands"],
	AceLibrary("Babble-Zone-2.2")["Feralas"]
}

L:RegisterTranslations("enUS", function() return {
	cmd = "Ysondre",

	tailsweep_cmd = "tailsweep",
	tailsweep_name = "Tail Sweep Alert",
	tailsweep_desc = "Warn for Tail Sweep",
	
	dreamfog_cmd = "dreamfog",
	dreamfog_name = "Dream Fog Sleep Alert",
	dreamfog_desc = "Warn for Dream Fog Sleep",
	
	noxiousbreath_cmd = "noxiousbreath",
	noxiousbreath_name = "Noxious Breath Alert",
	noxiousbreath_desc = "Warn for Noxious Breath",
	
	lightningwave_cmd = "lightningwave",
	lightningwave_name = "Lightning Wave Alert",
	lightningwave_desc = "Warn for Lightning Wave",
	
	summon_cmd = "summon",
	summon_name = "Summon Alert",
	summon_desc = "Warn for Summon",
	
	curseofthorns_cmd = "curseofthorns",
	curseofthorns_name = "Curse of Thorns Alert",
	curseofthorns_desc = "Warn for Curse of Thorns",
	
	silence_cmd = "silence",
	silence_name = "Silence Alert",
	silence_desc = "Warn for Silence",


	trigger_engage = "The strands of LIFE have been severed! The Dreamers must be avenged!", --CHAT_MSG_MONSTER_YELL
	
	--self
	msg_tailSweepYou = "Tail Sweep - Don't stand behind Dragons!",
	
	--self
	msg_dreamFogYou = "Dream Fog Sleep - Don't stand in the Dream Fog!",

	--if nox you, for loop, find bossTarget, if bossTarget not you then WarningSign + msg only tank should
	bar_noxiousBreathCd = "Noxious Breath CD",
	msg_noxiousBreathYou = "Noxious Breath - Don't stand in front of Dragons!",

	--if is 3+ then bar
	bar_noxiousBreath = " Noxious Breath",
	
	bar_lightningWave = "Lightning Wave CD",
	
	--Come forth, ye Dreamers â€“ and claim your vengeance!
		--WTF are those weird chars?
	trigger_summon = "Come forth, you Dreamers - and claim your vengeance!", --CHAT_MSG_MONSTER_YELL
	trigger_summon2 = "Come forth, ye Dreamers", --CHAT_MSG_MONSTER_YELL
	msg_summon = "Demented Druid Spirits - Kill the Adds!",
	msg_summonSoon = "Adds Soon",
	
	
	bar_curseOfThorns = " Thorns",
	msg_curseOfThorns = " Curse of Thorns - Decurse!",
	
	bar_silence = " Silenced",
	msg_silence = " Silenced - Dispel!",
} end )


L:RegisterTranslations("zhCN", function() return {
	-- Wind汉化修复Turtle-WOW中文数据
	-- Last update: 2024-06-22
    cmd = "Ysondre",

    tailsweep_cmd = "tailsweep",
    tailsweep_name = "龙尾扫击警报",
    tailsweep_desc = "龙尾扫击出现时进行警告",

    dreamfog_cmd = "dreamfog",
    dreamfog_name = "梦境迷雾昏睡警报",
    dreamfog_desc = "梦境迷雾昏睡出现时进行警告",

    noxiousbreath_cmd = "noxiousbreath",
    noxiousbreath_name = "毒性吐息警报",
    noxiousbreath_desc = "毒性吐息出现时进行警告",

    lightningwave_cmd = "lightningwave",
    lightningwave_name = "闪电波警报",
    lightningwave_desc = "闪电波出现时进行警告",

    summon_cmd = "summon",
    summon_name = "召唤警报",
    summon_desc = "召唤出现时进行警告",

    curseofthorns_cmd = "curseofthorns",
    curseofthorns_name = "荆棘诅咒警报",
    curseofthorns_desc = "荆棘诅咒出现时进行警告",

    silence_cmd = "silence",
    silence_name = "沉默警报",
    silence_desc = "沉默出现时进行警告",


	trigger_engage = "The strands of LIFE have been severed! The Dreamers must be avenged!", --CHAT_MSG_MONSTER_YELL
	
	--self
    msg_tailSweepYou = "龙尾扫击 - 不要站在龙的后面！",
	
	--self
    msg_dreamFogYou = "梦境迷雾昏睡 - 不要站在梦境迷雾之中！",

	--if nox you, for loop, find bossTarget, if bossTarget not you then WarningSign + msg only tank should
    bar_noxiousBreathCd = "毒性吐息 CD",
    msg_noxiousBreathYou = "毒性吐息 - 不要站在龙的前面！",

	--if is 3+ then bar
    bar_noxiousBreath = " 毒性吐息",
	
    bar_lightningWave = "闪电波 CD",
	
	--Come forth, ye Dreamers â€“ and claim your vengeance!
		--WTF are those weird chars?
	trigger_summon = "Come forth, you Dreamers - and claim your vengeance!", --CHAT_MSG_MONSTER_YELL
	trigger_summon2 = "Come forth, ye Dreamers", --CHAT_MSG_MONSTER_YELL
    msg_summon = "狂乱的德鲁伊之魂 - 击杀小怪！",
    msg_summonSoon = "小怪即将出现",
	
	
    bar_curseOfThorns = " 荆棘",
    msg_curseOfThorns = " 荆棘之咒 - 驱散诅咒！",
	
    bar_silence = " 沉默",
    msg_silence = " 沉默 - 驱散！",
    you = "you",
} end )
local timer = {
	dreamFog = 5,
	
	noxiousBreathFirstCd = 7,
	noxiousBreathCd = {9,11},
	noxiousBreathDur = 30,
	
	lightningWaveCd = {8.7,11},
	
	curseOfThornsDur = 180,
	
	silenceDur = 6,
}
local icon = {
	tailSweep = "inv_misc_monsterscales_05",
	dreamFog = "spell_nature_sleep",
	noxiousBreath = "spell_shadow_lifedrain02",
	
	lightningWave = "spell_nature_chainlightning",
	summon = "spell_holy_prayerofspirit",
	curseOfThorns = "spell_shadow_antishadow",
	silence = "spell_holy_silence",
}
local color = {
	noxiousBreathCd = "Black",
	noxiousBreathDur = "Red",
	
	lightningWaveCd = "Blue",
	
	curseOfThornsDur = "Magenta",
	
	silenceDur = "White",
}
local syncName = {
	noxiousBreath = "YsondreNoxiousBreath"..module.revision,
	noxiousBreathStacks = "YsondreNoxiousBreathStacks"..module.revision,
	noxiousBreathStacksFade = "YsondreNoxiousBreathStacksFade"..module.revision,
	
	lightningWave = "YsondreLightningWave"..module.revision,
	
	summon = "YsondreSummon"..module.revision,
	
	curseOfThorns = "YsondreCurseOfThorns"..module.revision,
	curseOfThornsFade = "YsondreCurseOfThornsFade"..module.revision,
	
	silence = "YsondreSilence"..module.revision,
	silenceFade = "YsondreSilenceFade"..module.revision,
}

local seventyFiveSoon = nil
local fiftySoon = nil
local twentyFiveSoon = nil

function module:OnEnable()
	--self:RegisterEvent("CHAT_MSG_SAY", "Event")--Debug
	
	self:RegisterEvent("CHAT_MSG_MONSTER_YELL") --trigger_engage, trigger_summon, trigger_summon2
	
	self:RegisterEvent("UNIT_HEALTH")
	
	self:RegisterCombatLog("SPELL_DAMAGE", "Tail Sweep", "TailSweepEvent")
	self:RegisterCombatLog("SPELL_AURA_APPLIED", "Sleep", "DreamFogEvent")
	self:RegisterCombatLog("SPELL_AURA_REMOVED", "Sleep", "DreamFogFadeEvent")
	self:RegisterCombatLog("SPELL_AURA_APPLIED", "Noxious Breath", "NoxiousBreathEvent")
	self:RegisterCombatLog("SPELL_AURA_APPLIED_DOSE", "Noxious Breath", "NoxiousBreathStackEvent")
	self:RegisterCombatLog("SPELL_AURA_REMOVED", "Noxious Breath", "NoxiousBreathFadeEvent")
	self:RegisterCombatLog({"SPELL_DAMAGE", "SPELL_MISSED"}, "Lightning Wave", "LightningWaveEvent")
	self:RegisterCombatLog("SPELL_AURA_APPLIED", "Curse of Thorns", "CurseOfThornsEvent")
	self:RegisterCombatLog("SPELL_AURA_REMOVED", "Curse of Thorns", "CurseOfThornsFadeEvent")
	self:RegisterCombatLog("SPELL_AURA_APPLIED", "Silence", "SilenceEvent")
	self:RegisterCombatLog("SPELL_AURA_REMOVED", "Silence", "SilenceFadeEvent")
	

	
	
	self:ThrottleSync(0.1, syncName.noxiousBreath)
	self:ThrottleSync(0.1, syncName.noxiousBreathStacks)
	self:ThrottleSync(0.1, syncName.noxiousBreathStacksFade)
	
	self:ThrottleSync(3, syncName.lightningWave)
	
	self:ThrottleSync(3, syncName.summon)
	
	self:ThrottleSync(0.1, syncName.curseOfThorns)
	self:ThrottleSync(0.1, syncName.curseOfThornsFade)
	
	self:ThrottleSync(0.1, syncName.silence)
	self:ThrottleSync(0.1, syncName.silenceFade)
end

function module:OnSetup()
end

function module:OnEngage()
	--if self.core:IsModuleActive("Ysondre", "Ashenvale") then self.core:DisableModule("Ysondre", "Ashenvale") end
	if self.core:IsModuleActive("Lethon", "Ashenvale") then self.core:DisableModule("Lethon", "Ashenvale") end
	if self.core:IsModuleActive("Taerar", "Ashenvale") then self.core:DisableModule("Taerar", "Ashenvale") end
	if self.core:IsModuleActive("Emeriss", "Ashenvale") then self.core:DisableModule("Emeriss", "Ashenvale") end
	
	seventyFiveSoon = nil
	fiftySoon = nil
	twentyFiveSoon = nil
	
	if self.db.profile.noxiousbreath then
		self:Bar(L["bar_noxiousBreathCd"], timer.noxiousBreathFirstCd, icon.noxiousBreath, true, color.noxiousBreathCd)
	end
	
	if self.db.profile.lightningwave then
		self:IntervalBar(L["bar_lightningWave"], timer.lightningWaveCd[1], timer.lightningWaveCd[2], icon.lightningWave, true, color.lightningWave)
	end
end

function module:OnDisengage()
end

function module:CHAT_MSG_MONSTER_YELL(msg)
	if msg == L["trigger_engage"] then
		module:SendEngageSync()
	
	elseif string.find(msg, L["trigger_summon"]) or string.find(msg, L["trigger_summon2"]) then
		self:Sync(syncName.summon)
	end
end

function module:UNIT_HEALTH(msg)
	if UnitName(msg) == module.translatedName then
		local healthPct = UnitHealth(msg) * 100 / UnitHealthMax(msg)
		if healthPct > 75 and healthPct <= 80 and seventyFiveSoon == nil and self.db.profile.summon then
			self:SeventyFiveSoon()
		elseif healthPct > 50 and healthPct <= 55 and fiftySoon == nil and self.db.profile.summon then
			self:FiftySoon()
		elseif healthPct > 25 and healthPct <= 30 and twentyFiveSoon == nil and self.db.profile.summon then
			self:TwentyFiveSoon()		
		end
	end
end

-- combat log handlers; ev is described at RegisterCombatLog in Core.lua
function module:TailSweepEvent(ev)
	if ev.sourceName == self.translatedName and ev.destGUID and ev.destGUID == UnitGUID("player") and self.db.profile.tailsweep then
		self:TailSweep()
	end
end

-- Dream Fog puts you to Sleep
function module:DreamFogEvent(ev)
	if ev.destGUID and ev.destGUID == UnitGUID("player") and self.db.profile.dreamfog then
		self:DreamFog()
	end
end

function module:DreamFogFadeEvent(ev)
	if ev.destGUID and ev.destGUID == UnitGUID("player") and self.db.profile.dreamfog then
		self:DreamFogFade()
	end
end

function module:NoxiousBreathEvent(ev)
	if ev.destName and BigWigs:IsGroupMember(ev.destFlags) then
		self:Sync(syncName.noxiousBreath .. " " .. ev.destName)
	end
end

function module:NoxiousBreathStackEvent(ev)
	if ev.destName and ev.amount and BigWigs:IsGroupMember(ev.destFlags) then
		self:Sync(syncName.noxiousBreath .. " " .. ev.destName)
		self:Sync(syncName.noxiousBreathStacks .. " " .. ev.destName .. " " .. ev.amount)
	end
end

function module:NoxiousBreathFadeEvent(ev)
	if ev.destName and BigWigs:IsGroupMember(ev.destFlags) then
		self:Sync(syncName.noxiousBreathStacksFade .. " " .. ev.destName)
	end
end

function module:LightningWaveEvent(ev)
	if ev.sourceName == self.translatedName then
		self:Sync(syncName.lightningWave)
	end
end

function module:CurseOfThornsEvent(ev)
	if ev.destName and BigWigs:IsGroupMember(ev.destFlags) then
		self:Sync(syncName.curseOfThorns .. " " .. ev.destName)
	end
end

function module:CurseOfThornsFadeEvent(ev)
	if ev.destName and BigWigs:IsGroupMember(ev.destFlags) then
		self:Sync(syncName.curseOfThornsFade .. " " .. ev.destName)
	end
end

function module:SilenceEvent(ev)
	if ev.destName and BigWigs:IsGroupMember(ev.destFlags) then
		self:Sync(syncName.silence .. " " .. ev.destName)
	end
end

function module:SilenceFadeEvent(ev)
	if ev.destName and BigWigs:IsGroupMember(ev.destFlags) then
		self:Sync(syncName.silenceFade .. " " .. ev.destName)
	end
end


function module:BigWigs_RecvSync(sync, rest, nick)
	if sync == syncName.noxiousBreath and rest and self.db.profile.noxiousbreath then
		self:NoxiousBreath(rest)
	elseif sync == syncName.noxiousBreathStacks and rest and self.db.profile.noxiousbreath then
		self:NoxiousBreathStacks(rest)
	elseif sync == syncName.noxiousBreathStacksFade and rest and self.db.profile.noxiousbreath then
		self:NoxiousBreathStacksFade(rest)
	
	elseif sync == syncName.lightningWave and self.db.profile.lightningwave then
		self:LightningWave()
		
	elseif sync == syncName.summon and self.db.profile.summon then
		self:Summon()
	
	elseif sync == syncName.curseOfThorns and rest and self.db.profile.curseofthorns then
		self:CurseOfThorns(rest)
	elseif sync == syncName.curseOfThornsFade and rest and self.db.profile.curseofthorns then
		self:CurseOfThornsFade(rest)
	
	elseif sync == syncName.silence and rest and self.db.profile.silence then
		self:Silence(rest)
	elseif sync == syncName.silenceFade and rest and self.db.profile.silence then
		self:SilenceFade(rest)
	end
end


function module:TailSweep()
	self:Message(L["msg_tailSweepYou"], "Personal", false, nil, false)
	self:WarningSign(icon.tailSweep, 1)
end

function module:DreamFog()
	self:Message(L["msg_dreamFogYou"], "Personal", false, nil, false)
	self:WarningSign(icon.dreamFog, timer.dreamFog)
end

function module:DreamFogFade()
	self:RemoveWarningSign(icon.dreamFog)
end

function module:NoxiousBreath(rest)
	self:IntervalBar(L["bar_noxiousBreathCd"], timer.noxiousBreathCd[1], timer.noxiousBreathCd[2], icon.noxiousBreath, true, color.noxiousBreathCd)
	
	if rest == UnitName("Player") then
		for i=1,GetNumRaidMembers() do
			if UnitName("raid"..i.."Target") == "Ysondre" then
				if UnitName("raid"..i.."TargetTarget") ~= UnitName("Player") then
					self:Message(L["msg_noxiousBreathYou"], "Urgent", false, nil, false)
					self:Sound("Beware")
					self:WarningSign(icon.noxiousBreath, 1)
				end
				break
			end
		end
	end
end

function module:NoxiousBreathStacks(rest)
	local stacksPlayer = strsub(rest,0,strfind(rest," ") - 1)
	local stacksQty = tonumber(strsub(rest,strfind(rest," "),strlen(rest)))
	
	if type(stacksQty) == "number" then
		if stacksQty >= 3 then
			for i=1,GetNumRaidMembers() do
				if UnitName("raid"..i) == stacksPlayer then
					self:RemoveBar(stacksPlayer.." ".."3"..L["bar_noxiousBreath"])
					self:RemoveBar(stacksPlayer.." ".."4"..L["bar_noxiousBreath"])
					self:RemoveBar(stacksPlayer.." ".."5"..L["bar_noxiousBreath"])
					self:RemoveBar(stacksPlayer.." ".."6"..L["bar_noxiousBreath"])
					self:RemoveBar(stacksPlayer.." ".."7"..L["bar_noxiousBreath"])
					self:RemoveBar(stacksPlayer.." ".."8"..L["bar_noxiousBreath"])
					self:RemoveBar(stacksPlayer.." ".."9"..L["bar_noxiousBreath"])
					self:RemoveBar(stacksPlayer.." ".."10"..L["bar_noxiousBreath"])

					self:Bar(stacksPlayer.." "..stacksQty..L["bar_noxiousBreath"], timer.noxiousBreathDur, icon.noxiousBreath, true, color.noxiousBreathDur)
					break
				end
			end
		end
	end
end

function module:NoxiousBreathStacksFade(rest)
	self:RemoveBar(rest.." ".."3"..L["bar_noxiousBreath"])
	self:RemoveBar(rest.." ".."4"..L["bar_noxiousBreath"])
	self:RemoveBar(rest.." ".."5"..L["bar_noxiousBreath"])
	self:RemoveBar(rest.." ".."6"..L["bar_noxiousBreath"])
	self:RemoveBar(rest.." ".."7"..L["bar_noxiousBreath"])
	self:RemoveBar(rest.." ".."8"..L["bar_noxiousBreath"])
	self:RemoveBar(rest.." ".."9"..L["bar_noxiousBreath"])
	self:RemoveBar(rest.." ".."10"..L["bar_noxiousBreath"])
end

function module:LightningWave()
	self:IntervalBar(L["bar_lightningWave"], timer.lightningWaveCd[1], timer.lightningWaveCd[2], icon.lightningWave, true, color.lightningWaveCd)
end

function module:Summon()
	self:Message(L["msg_summon"], "Urgent", false, nil, false)
	self:Sound("Alarm")
	self:WarningSign(icon.summon, 1)
end

function module:SeventyFiveSoon()
	seventyFiveSoon = nil
	self:Message(L["msg_summonSoon"])
end

function module:FiftySoon()
	fiftySoon = nil
	self:Message(L["msg_summonSoon"])
end

function module:TwentyFiveSoon()
	twentyFiveSoon = nil
	self:Message(L["msg_summonSoon"])
end

function module:CurseOfThorns(rest)
	self:Bar(rest..L["bar_curseOfThorns"], timer.curseOfThornsDur, icon.curseOfThorns, true, color.curseOfThornsDur)
	
	if BigWigs:PlayerClass() == "DRUID" or BigWigs:PlayerClass() == "MAGE" then
		self:Message(rest..L["msg_curseOfThorns"], "Important", false, nil, false)
		self:Sound("Info")
		self:WarningSign(icon.curseOfThorns, 0.7)
	end
end

function module:CurseOfThornsFade(rest)
	self:RemoveBar(rest..L["bar_curseOfThorns"])
end

function module:Silence(rest)
	self:Bar(rest..L["bar_silence"], timer.silenceDur, icon.silence, true, color.silenceDur)
	
	if BigWigs:PlayerClass() == "PRIEST" or BigWigs:PlayerClass() == "PALADIN" then
		self:Message(rest..L["msg_silence"], "Important", false, nil, false)
		self:Sound("Info")
		self:WarningSign(icon.silence, 0.7)
	end
end

function module:SilenceFade(rest)
	self:RemoveBar(rest..L["bar_silence"])
end
