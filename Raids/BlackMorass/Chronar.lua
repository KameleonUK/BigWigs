
local module, L = BigWigs:ModuleDeclaration("Chronar", "The Black Morass")

module.revision = 30029
module.combatLog = true -- triggers come from the combat log; boss death from UNIT_DIED
module.enabletrigger = module.translatedName
module.toggleoptions = {"reflect", "ms", "enrage", "bosskill"}
module.zonename = {
	AceLibrary("AceLocale-2.2"):new("BigWigs")["The Black Morass"],
	AceLibrary("Babble-Zone-2.2")["The Black Morass"],
}

L:RegisterTranslations("enUS", function() return {
	cmd = "Chronar",

	reflect_cmd = "reflect",
	reflect_name = "Spell Reflect Alert",
	reflect_desc = "Warn for Spell Reflect",
	
	ms_cmd = "ms",
	ms_name = "Mortal Strike Alert",
	ms_desc = "Warns for Mortal Strike",
	
	enrage_cmd = "enrage",
	enrage_name = "Enrage Alert",
	enrage_desc = "Warns for Enrage",
	
	trigger_engage = "It seems we have visitors. You should not have come here mortals, now I will ensure that you will not leave.",--CHAT_MSG_MONSTER_YELL
	
	bar_reflect = "Spell Reflect",
	msg_reflect = "Chronar is reflecting Spells!",
	
	bar_ms = " Mortal Strike",
	
	msg_enrage = "Enrage!",
} end )


L:RegisterTranslations("zhCN", function() return {
	-- Wind汉化修复Turtle-WOW中文数据
	-- Last update: 2024-06-22
    cmd = "Chronar",

    reflect_cmd = "reflect",
    reflect_name = "法术反射警报",
    reflect_desc = "法术反射出现时进行警告",
    
    ms_cmd = "ms",
    ms_name = "致死打击警报",
    ms_desc = "致死打击出现时进行警告",
    
    enrage_cmd = "enrage",
    enrage_name = "激怒警报",
    enrage_desc = "激怒出现时进行警告",
    
    trigger_engage = "It seems we have visitors. You should not have come here mortals, now I will ensure that you will not leave.",--CHAT_MSG_MONSTER_YELL
    
    bar_reflect = "法术反射",
    msg_reflect = "克罗纳尔正在反射法术！",
    
    bar_ms = "致死打击",
    
    msg_enrage = "激怒！",
    you = "you",
} end )
local timer = {
	reflect = 10,
	ms = 5,
}
local icon = {
	reflect = "Spell_Arcane_Blink",
	ms = "ability_warrior_savageblow",
	enrage = "Spell_Shadow_UnholyFrenzy",
}
local color = {
	reflect = "Blue",
	ms = "Red",
}
local syncName = {
	reflect = "ChronarReflect"..module.revision,
	reflectFade = "ChronarReflectFade"..module.revision,
	ms = "ChronarMs"..module.revision,
	msFade = "ChronarMsFade"..module.revision,
	enrage = "ChronarEnrage"..module.revision,
}


function module:OnEnable()
	--self:RegisterEvent("CHAT_MSG_SAY", "Event")--Debug

	self:RegisterCombatLog("SPELL_AURA_APPLIED", "Reflection", "ReflectionEvent")
	self:RegisterCombatLog("SPELL_AURA_REMOVED", "Reflection", "ReflectionFadeEvent")
	self:RegisterCombatLog("SPELL_AURA_APPLIED", "Mortal Strike", "MortalStrikeEvent")
	self:RegisterCombatLog("SPELL_AURA_REMOVED", "Mortal Strike", "MortalStrikeFadeEvent")
	self:RegisterCombatLog("SPELL_AURA_APPLIED", "Enrage", "EnrageEvent")
	
	
	
	self:RegisterEvent("CHAT_MSG_MONSTER_YELL")--trigger_engage
	
	self:ThrottleSync(1, syncName.reflect)
	self:ThrottleSync(1, syncName.reflectFade)
	self:ThrottleSync(1, syncName.ms)
	self:ThrottleSync(1, syncName.msFade)
	self:ThrottleSync(5, syncName.enrage)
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
function module:ReflectionEvent(ev)
	if ev.destName == self.translatedName then
		self:Sync(syncName.reflect)
	end
end

function module:ReflectionFadeEvent(ev)
	if ev.destName == self.translatedName then
		self:Sync(syncName.reflectFade)
	end
end

function module:MortalStrikeEvent(ev)
	if ev.destName and BigWigs:IsGroupMember(ev.destFlags) then
		self:Sync(syncName.ms .. " " .. ev.destName)
	end
end

function module:MortalStrikeFadeEvent(ev)
	if ev.destName and BigWigs:IsGroupMember(ev.destFlags) then
		self:Sync(syncName.msFade .. " " .. ev.destName)
	end
end

function module:EnrageEvent(ev)
	if ev.destName == self.translatedName then
		self:Sync(syncName.enrage)
	end
end


function module:BigWigs_RecvSync(sync, rest, nick)
	if sync == syncName.reflect and self.db.profile.reflect then
		self:Reflect()
	elseif sync == syncName.reflectFade and self.db.profile.reflect then
		self:ReflectFade()
	elseif sync == syncName.ms and rest and self.db.profile.ms then
		self:Ms(rest)
	elseif sync == syncName.msFade and rest and self.db.profile.ms then
		self:MsFade(rest)
	elseif sync == syncName.enrage and self.db.profile.enrage then
		self:Enrage()
	end
end


function module:Reflect()
	self:Bar(L["bar_reflect"], timer.reflect, icon.reflect, true, color.reflect)
	
	if BigWigs:PlayerClass() ~= "WARRIOR" and BigWigs:PlayerClass() ~= "ROGUE" then
		self:WarningSign(icon.reflect, 0.7)
		self:Sound("Info")
		self:Message(L["msg_reflect"], "Urgent", false, nil, false)
	end
end

function module:ReflectFade()
	self:RemoveBar(L["bar_reflect"])
end

function module:Ms(rest)
	self:Bar(rest..L["bar_ms"], timer.ms, icon.ms, true, color.ms)
end

function module:MsFade(rest)
	self:RemoveBar(rest..L["bar_ms"])
end

function module:Enrage()
	self:Message(L["msg_enrage"], "Attention", false, nil, false)
	self:WarningSign(icon.enrage, 0.7)
	self:Sound("Beware")
end
