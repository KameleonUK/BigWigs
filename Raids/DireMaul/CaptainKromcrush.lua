
local module, L = BigWigs:ModuleDeclaration("Captain Kromcrush", "Dire Maul")

module.revision = 30002
module.combatLog = true -- triggers come from the combat log; boss death from UNIT_DIED
module.enabletrigger = module.translatedName
module.toggleoptions = {"retaliation", "adds", "fear", "bosskill"}
module.zonename = {
	AceLibrary("AceLocale-2.2"):new("BigWigs")["Dire Maul"],
	AceLibrary("Babble-Zone-2.2")["Dire Maul"],
}

L:RegisterTranslations("enUS", function() return {
	cmd = "CaptainKromcrush",

	retaliation_cmd = "retaliation",
	retaliation_name = "Retaliation warnings",
	retaliation_desc = "Announces for his Retaliation ability",
	
	adds_cmd = "adds",
	adds_name = "Adds warnings",
	adds_desc = "Announces when adds are summoned",
	
	fear_cmd = "fear",
	fear_name = "Fear warnings",
	fear_desc = "Fear timer bars",
	
	fearMessage = "Feared",
	fearBar = "Fear CD",
	
	retaliationUpMessage = "Retaliation! Stop damage!",
	
	retaliationDownMessage = "Retaliation faded! Go!",
	
	retaliationHurtMessage = "I'm an idiot taking damage from Retaliation",
	
	addsTrigger = "Help me crush these punys",
	addsUpMessage = "Adds are up!",
} end)


L:RegisterTranslations("zhCN", function() return {
	-- Wind汉化修复Turtle-WOW中文数据
	-- Last update: 2024-06-22
    cmd = "CaptainKromcrush",

    retaliation_cmd = "retaliation",
    retaliation_name = "反击风暴警告",
    retaliation_desc = "通报他的反击风暴技能",

    adds_cmd = "adds",
    adds_name = "增援警告",
    adds_desc = "通报增援被召唤时",

    fear_cmd = "fear",
    fear_name = "恐惧警告",
    fear_desc = "恐惧计时条",

    fearMessage = "被恐惧",
    fearBar = "恐惧冷却",

    retaliationUpMessage = "反击风暴！停止输出！",

    retaliationDownMessage = "反击风暴结束！上！",

    retaliationHurtMessage = "我是个白痴，被反击风暴伤害到了",

    addsTrigger = "Help me crush these punys",
    addsUpMessage = "增援出现了！",
} end)
local timer = {
	retaliation = 15,
	fear = 11.4,
}

local icon = {
	retaliation = "ability_warrior_challange",
	fear = "spell_shadow_possession",
	sheep = "spell_nature_polymorph",
	trap = "spell_frost_chainsofice",
	tremor = "spell_nature_tremortotem",
}

local syncName = {
}

local _, playerClass = UnitClass("player")

local lastFear = 0

function module:OnEnable()
	self:RegisterCombatLog({"SPELL_AURA_APPLIED", "SPELL_MISSED"}, "Intimidating Shout", "FearEvent")
	self:RegisterCombatLog("SPELL_AURA_APPLIED", "Retaliation", "RetaliationEvent")
	self:RegisterCombatLog("SPELL_AURA_REMOVED", "Retaliation", "RetaliationFadeEvent")
	self:RegisterCombatLog("SPELL_DAMAGE", "Retaliation", "RetaliationHitEvent")
	
	self:RegisterEvent("CHAT_MSG_MONSTER_YELL", "YellEvent")
	
end

function module:OnSetup()

end

function module:OnEngage()
	if playerClass == "SHAMAN" then
		self:WarningSign(icon.tremor, 0.7)
		self:Sound("Beware")
	end
	self:Bar(L["fearBar"], timer.fear, icon.fear, true, "white")
	if UnitName("target") == "Captain Kromcrush" and (IsRaidLeader() or IsRaidOfficer()) then
		klhtm.net.sendmessage("target " .. "Captain Kromcrush")
	end
end

function module:OnDisengage()

end

function module:YellEvent(msg)
	if string.find(msg, L["addsTrigger"]) then
		self:AddsUp()
	end
end

-- combat log handlers; ev is described at RegisterCombatLog in Core.lua
function module:FearEvent(ev)
	if ev.sourceName == self.translatedName or (ev.subevent == "SPELL_AURA_APPLIED" and BigWigs:IsGroupMember(ev.destFlags)) then
		self:Fear()
	end
end

function module:RetaliationEvent(ev)
	if ev.destName == self.translatedName then
		self:RetaliationUp()
	end
end

function module:RetaliationFadeEvent(ev)
	if ev.destName == self.translatedName then
		self:RetaliationDown()
	end
end

function module:RetaliationHitEvent(ev)
	if ev.sourceName == self.translatedName and ev.destGUID and ev.destGUID == UnitGUID("player") then
		self:RetaliationHurt()
	end
end

function module:AddsUp()
	if playerClass == "PRIEST" or playerClass == "WARLOCK" then
		self:WarningSign(icon.fear, 0.7)
	end
	if playerClass == "MAGE" then
		self:WarningSign(icon.sheep, 0.7)
	end
	if playerClass == "HUNTER" then
		self:WarningSign(icon.trap, 0.7)
	end
	self:Message(L["addsUpMessage"], "Urgent", false, "Beware", false)
end

function module:Fear()
	if GetTime() > lastFear + 2 then
		lastFear = GetTime()
		self:Message(L["fearMessage"], "Attention", false, "Long", false)
		self:Bar(L["fearBar"], timer.fear, icon.fear, true, "white")
	end
end

function module:RetaliationUp()
	if playerClass == "WARRIOR" or playerClass == "ROGUE" then
		self:Message(L["retaliationUpMessage"], "Important", false, "Beware", false)
		self:WarningSign(icon.retaliation, 15)
	end
end

function module:RetaliationDown()
	if playerClass == "WARRIOR" or playerClass == "ROGUE" then
		self:Message(L["retaliationDownMessage"], "Important", false, "gogogo", false)
		self:RemoveWarningSign(icon.retaliation)
	end
end

function module:RetaliationHurt()
	self:SendSay(L["retaliationHurtMessage"])
end
