local module, L = BigWigs:ModuleDeclaration("Pyroguard Emberseer", "Blackrock Spire")

local adds = AceLibrary("Babble-Boss-2.2")["Blackhand Incarcerator"]
local boss = AceLibrary("Babble-Boss-2.2")["Pyroguard Emberseer"]

module.revision = 30025
module.combatLog = true -- triggers come from the combat log; boss death from UNIT_DIED
module.enabletrigger = {adds, boss}
module.toggleoptions = {"firenova", "bosskill"}
module.zonename = {
	AceLibrary("AceLocale-2.2"):new("BigWigs")["Blackrock Spire"],
	AceLibrary("Babble-Zone-2.2")["Blackrock Spire"],
}

L:RegisterTranslations("enUS", function() return {
	cmd = "Emberseer",

	firenova_cmd = "firenova",
	firenova_name = "Fire Nova Timer",
	firenova_desc = "Indicates time left to next Fire Nova.",

	trigger_engage = "Ha! Ha! Ha! Thank you for freeing me, fools. Now let me repay you by charring the flesh from your bones.",--CHAT_MSG_MONSTER_SAY

	bar_firenova = "Fire Nova",
	
	msg_addDead = "/7 Incarcerator Dead",
	
} end )


L:RegisterTranslations("zhCN", function() return {
	-- Wind汉化修复Turtle-WOW中文数据
	-- Last update: 2024-06-22
	cmd = "Emberseer",

	firenova_cmd = "firenova",
    firenova_name = "火焰新星计时器",
    firenova_desc = "显示下一次火焰新星的剩余时间。",

	trigger_engage = "Ha! Ha! Ha! Thank you for freeing me, fools. Now let me repay you by charring the flesh from your bones.",--CHAT_MSG_MONSTER_SAY

    bar_firenova = "火焰新星",
	
    msg_addDead = "/7 监禁者死亡",
	
} end )
local timer = {
	firenova = 6,
}
local icon = {
	firenova = "spell_fire_sealoffire",
}
local syncName = {
	firenova = "emberseerFirenova"..module.revision,
}
local color = {
	firenova = "Red",
}

local bwIncarceratorDeadCount = 0

function module:OnEnable()
	--self:RegisterEvent("CHAT_MSG_SAY", "Event") --debug
	self:RegisterCombatLog({"SPELL_CAST_SUCCESS", "SPELL_DAMAGE", "SPELL_MISSED"}, "Fire Nova", "FireNovaEvent")
	self:RegisterCombatLog("UNIT_DIED", nil, "UnitDied")
	
	self:RegisterEvent("CHAT_MSG_MONSTER_SAY") --trigger_engage
	
	self:ThrottleSync(3, syncName.firenova)
end

function module:OnSetup()
	self.started = nil
	bwIncarceratorDeadCount = 0
end

function module:OnEngage()
end

function module:OnDisengage()
end

function module:OnRegister()
	self:RegisterEvent("MINIMAP_ZONE_CHANGED")
end
function module:MINIMAP_ZONE_CHANGED(msg)
	if GetMinimapZoneText() ~= "Hall of Binding" or self.core:IsModuleActive(module.translatedName) then
		return
	end

	self.core:EnableModule(module.translatedName)
end

function module:CHAT_MSG_MONSTER_SAY(msg)
	if msg == L["trigger_engage"] then
		module:SendEngageSync()
	end
end

-- UNIT_DIED: the Incarcerators (Emberseer's own death comes from the core)
function module:UnitDied(ev)
	if ev.destName == "Blackhand Incarcerator" then
		bwIncarceratorDeadCount = bwIncarceratorDeadCount + 1
		self:Message(bwIncarceratorDeadCount..L["msg_addDead"], "Important", false, nil, false)
	end
end

-- combat log handlers; ev is described at RegisterCombatLog in Core.lua
function module:FireNovaEvent(ev)
	if ev.sourceName == boss or ev.sourceName == adds then
		self:Sync(syncName.firenova)
	end
end

function module:BigWigs_RecvSync(sync, rest, nick)
	if sync == syncName.firenova and self.db.profile.firenova then
		self:Firenova()
	end
end

function module:Firenova()
	self:Bar(L["bar_firenova"], timer.firenova, icon.firenova, true, color.firenova)
end
