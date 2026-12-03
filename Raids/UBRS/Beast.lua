local module, L = BigWigs:ModuleDeclaration("The Beast", "Blackrock Spire")

module.revision = 30025
module.combatLog = true -- triggers come from the combat log; boss death from UNIT_DIED
module.enabletrigger = module.translatedName
module.toggleoptions = {"fear","bosskill"}
module.zonename = {
	AceLibrary("AceLocale-2.2"):new("BigWigs")["Blackrock Spire"],
	AceLibrary("Babble-Zone-2.2")["Blackrock Spire"],
}

L:RegisterTranslations("enUS", function() return {
	cmd = "Beast",
	
	fear_cmd = "fear",
	fear_name = "Fear",
	fear_desc = "Fear cooldown timer.",
	
	bar_fearDuration = "Fear Duration",
	bar_fearCd = "Fear CD",
} end )


L:RegisterTranslations("zhCN", function() return {
	-- Wind汉化修复Turtle-WOW中文数据
	-- Last update: 2024-06-22
    cmd = "Beast",

    fear_cmd = "fear",
    fear_name = "恐惧",
    fear_desc = "恐惧冷却计时器。",
    
    bar_fearDuration = "恐惧持续时间",
    bar_fearCd = "恐惧冷却",
} end )
local timer = {
	fearCd = 10,
	fearDuration = 5,
}

local icon = {
	fear = "ability_devour",
}

local syncName = {
	fear = "TheBeastFear"..module.revision,
}

local color = {
	fearCd = "White",
	fearDuration = "Black",
}

function module:OnEnable()
	--self:RegisterEvent("CHAT_MSG_SAY", "Event") --debug
	self:RegisterCombatLog("SPELL_AURA_APPLIED", "Terrifying Roar", "FearEvent")
	
	self:ThrottleSync(3, syncName.fear)
end

function module:OnSetup()
end

function module:OnEngage()
end

function module:OnDisengage()
end

-- combat log handlers; ev is described at RegisterCombatLog in Core.lua
function module:FearEvent(ev)
	if BigWigs:IsGroupMember(ev.destFlags) then
		self:Sync(syncName.fear)
	end
end

function module:BigWigs_RecvSync(sync, rest, nick)
	if sync == syncName.fear and self.db.profile.fear then
		self:Fear()
	end
end

function module:Fear()
	self:Bar(L["bar_fearDuration"], timer.fearDuration, icon.fear, true, color.fearDuration)
	self:DelayedBar(timer.fearDuration, L["bar_fearCd"], timer.fearCd, icon.fear, true, color.fearCd)
end
