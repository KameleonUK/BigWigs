local module, L = BigWigs:ModuleDeclaration("General Drakkisath", "Blackrock Spire")

module.revision = 30025
module.combatLog = true -- triggers come from the combat log; boss death from UNIT_DIED
module.enabletrigger = module.translatedName
module.toggleoptions = {"flamestrike", "conflag", "conflagproxy", "adds", "bosskill"}
module.zonename = {
	AceLibrary("AceLocale-2.2"):new("BigWigs")["Blackrock Spire"],
	AceLibrary("Babble-Zone-2.2")["Blackrock Spire"],
}

--[[Testing stuff
/script SendAddonMessage("BigWigs","DrakkisathAddDead", "RAID", "Relar");
/script SendAddonMessage("BigWigs","MagmadarPanic"..20041, "RAID", "Relar");
/script SendAddonMessage("BigWigs","DrakkisathConflagged"..20059 .."_ Relar", "RAID", "Relar"); works with rest method
/script SendAddonMessage("BigWigs","FaerlinaDispel"..30010 .." Relar", "RAID", "Relar");
/script SendAddonMessage("BigWigs","DrakkisathConflagged"..20059 .."_Relar", "RAID", "Relar"); works with substring method
--]]

L:RegisterTranslations("enUS", function() return {
	cmd = "Drakkisath",
	
	flamestrike_cmd = "flamestrike",
	flamestrike_name = "Standing in Flamestrike alert",
	flamestrike_desc = "Warn if you are standing in Flamestrike area",
	
	conflag_cmd = "conflag",
	conflag_name = "Conflagration alerts",
	conflag_desc = "Warn for Conflagration",
	
	conflagproxy_cmd = "conflagproxy",
	conflagproxy_name = "Damage from nearby Conflafration alert",
	conflagproxy_desc = "Warn for Damage from nearby Conflagration friendly fire",
	
	adds_cmd = "adds",
	adds_name = "Dead adds counter",
	adds_desc = "Announces dead Chromatic Elite Guards",
	
	
	
	bar_conflag = " Conflag",
	msg_conflag = " Conflag",
	
	msg_flamestrike = "Move away from Flamestrike!",
	
	msg_conflagProxy = "Move away from Conflag'd person you idiot!!!",

	msg_addDead = "/2 add dead",
	msg_bringBossBack = "Adds are dead, bring Drakkisath back!",
} end)


L:RegisterTranslations("zhCN", function() return {
	-- Wind汉化修复Turtle-WOW中文数据
	-- Last update: 2024-06-22
    cmd = "Drakkisath",

    flamestrike_cmd = "flamestrike",
    flamestrike_name = "烈焰风暴警报",
    flamestrike_desc = "当站在烈焰风暴范围时进行警告",

    conflag_cmd = "conflag",
    conflag_name = "燃烧警报",
    conflag_desc = "燃烧出现时进行警告",

    conflagproxy_cmd = "conflagproxy",
    conflagproxy_name = "附近燃烧伤害警报",
    conflagproxy_desc = "对附近友方造成的燃烧伤害进行警告",

    adds_cmd = "adds",
    adds_name = "已死亡增援计数",
    adds_desc = "通报死亡的多彩精英卫兵数量",



    bar_conflag = " 燃烧",
    msg_conflag = " 燃烧",

    msg_flamestrike = "从烈焰风暴中离开！",

    msg_conflagProxy = "远离附近燃烧的人，你这个傻瓜！！！",

    msg_addDead = "/2 增援死亡",
    msg_bringBossBack = "增援死了，把达基萨斯拉回来！",
    generaldrakkisathdies = "达基萨斯将军已死。",
    you = "you",
} end)
local timer = {
	conflag = 10,
}
local icon = {
	flamestrike = "spell_fire_selfdestruct",
	conflag = "spell_fire_incinerate",
}
local color = {
	conflag = "Red",
}
local syncName = {
	conflag = "DrakkisathConflag"..module.revision,
	conflagFade = "DrakkisathConflagFade"..module.revision,
	addsDead = "DrakkisathAddsDead"..module.revision,
}

local bwDrakAddsDead = 0

function module:OnEnable()
	--self:RegisterEvent("CHAT_MSG_SAY", "Event")--debug
	
	self:RegisterCombatLog("SPELL_AURA_APPLIED", "Flamestrike", "FlamestrikeEvent")
	self:RegisterCombatLog("SPELL_AURA_REMOVED", "Flamestrike", "FlamestrikeFadeEvent")
	self:RegisterCombatLog("SPELL_AURA_APPLIED", "Conflagration", "ConflagEvent")
	self:RegisterCombatLog("SPELL_AURA_REMOVED", "Conflagration", "ConflagFadeEvent")
	self:RegisterCombatLog("SPELL_DAMAGE", "Conflagration", "ConflagProxyEvent")
	self:RegisterCombatLog("UNIT_DIED", nil, "UnitDied")
	
	
	self:ThrottleSync(0.5, syncName.addsDead)
	self:ThrottleSync(2, syncName.conflag)
	self:ThrottleSync(2, syncName.conflagFade)
end

function module:OnSetup()
end

function module:OnEngage()
	bwDrakAddsDead = 0
end

function module:OnDisengage()
end

-- UNIT_DIED: the Chromatic Elite Guards (Drakkisath's own death comes from the core)
function module:UnitDied(ev)
	if ev.destName == "Chromatic Elite Guard" then
		bwDrakAddsDead = bwDrakAddsDead + 1
		if self.db.profile.adds then
			self:Message(bwDrakAddsDead..L["msg_addDead"], "Important", false, nil, false)
		end
		if bwDrakAddsDead == 2 then
			self:Sync(syncName.addsDead)
		end
		
	end
end

-- combat log handlers; ev is described at RegisterCombatLog in Core.lua
function module:ConflagEvent(ev)
	if ev.destName and BigWigs:IsGroupMember(ev.destFlags) then
		self:Sync(syncName.conflag .. " " .. ev.destName)
	end
end

function module:ConflagFadeEvent(ev)
	if ev.destName and BigWigs:IsGroupMember(ev.destFlags) then
		self:Sync(syncName.conflagFade .. " " .. ev.destName)
	end
end

function module:FlamestrikeEvent(ev)
	if ev.destGUID and ev.destGUID == UnitGUID("player") then
		self:Flamestrike()
	end
end

function module:FlamestrikeFadeEvent(ev)
	if ev.destGUID and ev.destGUID == UnitGUID("player") then
		self:FlamestrikeFade()
	end
end

-- a conflagrated player near you burning you
function module:ConflagProxyEvent(ev)
	local me = UnitGUID("player")
	if ev.destGUID == me and ev.sourceGUID ~= me then
		self:ConflagProxy()
	end
end


function module:BigWigs_RecvSync(sync, rest, nick)
	if sync == syncName.conflag and rest and self.db.profile.conflag then
		self:Conflag(rest)
	elseif sync == syncName.conflagFade and rest and self.db.profile.conflag then
		self:ConflagFade(rest)
	elseif sync == syncName.addsDead and self.db.profile.adds then
		self:AddsDead()
	end
end


function module:Flamestrike()
	self:WarningSign(icon.flamestrike, 10)
	self:Sound("Info")
	self:Message(L["msg_flamestrike"], "Urgent", false, nil, false)
end

function module:FlamestrikeFade()
	self:RemoveWarningSign(icon.flamestrike)
end

function module:ConflagProxy()
	self:WarningSign(icon.conflag, 0.7)
	self:Sound("Info")
	self:Message(L["msg_conflagProxy"], "Urgent", false, nil, false)
end

function module:Conflag(rest)
	self:Message(rest..L["msg_conflag"], "Important", false, nil, false)
	self:Sound("Beware")
	self:Bar(rest..L["bar_conflag"], timer.conflag, icon.conflag, true, color.conflag)
end

function module:ConflagFade(rest)
	self:RemoveBar(rest..L["bar_conflag"])
end

function module:AddsDead()
	self:Message(L["msg_bringBossBack"], "Important", false, nil, false)
end
