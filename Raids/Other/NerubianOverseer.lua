local module, L = BigWigs:ModuleDeclaration("Nerubian Overseer", "Eastern Plaguelands")

module.revision = 30070
module.combatLog = true -- triggers come from the combat log; boss death from UNIT_DIED
module.enabletrigger = module.translatedName
module.toggleoptions = { "shadowshock", "venomspit", "poisoncloud", "corrosivepoison", "necroticpoison", "webspray", "explode", "bosskill" }
module.zonename = {
	AceLibrary("AceLocale-2.2"):new("BigWigs")["Outdoor Raid Bosses Zone"],
	AceLibrary("Babble-Zone-2.2")["Eastern Plaguelands"],
}

L:RegisterTranslations("enUS", function()
	return {
		cmd = "NerubianOverseer",

		shadowshock_cmd = "shadowshock",
		shadowshock_name = "Shadow Shock adds Alert",
		shadowshock_desc = "Warn for Shadow Shock",

		venomspit_cmd = "venomspit",
		venomspit_name = "Venom Spit adds Alert",
		venomspit_desc = "Warn for Venom Spit",

		poisoncloud_cmd = "poisoncloud",
		poisoncloud_name = "Poison Cloud Alert",
		poisoncloud_desc = "Warns for Poison Cloud",

		corrosivepoison_cmd = "corrosivepoison",
		corrosivepoison_name = "Corrosive Poison Alert",
		corrosivepoison_desc = "Warns for Corrosive Poison",

		necroticpoison_cmd = "necroticpoison",
		necroticpoison_name = "Necrotic Poison Alert",
		necroticpoison_desc = "Warns for Necrotic Poison",

		webspray_cmd = "webspray",
		webspray_name = "Web Spray Alert",
		webspray_desc = "Warns for Web Spray",

		explode_cmd = "explode",
		explode_name = "Explode Alert",
		explode_desc = "Warns for Explode",


		--750 shadow damage, 10sec CD
		bar_shadowShock = "Shadow Shock",

		--poison dot, 30sec flat
		bar_venomSpit = "Venom Spit",


		-- -5k armor, 700dmg/5sec 30sec, poison
		bar_corrosivePoison = " Corrosive Poison",

		-- -90% healing, 30sec, happens on anyone, often, only warn if on tank
		bar_necroticPoison = " Necrotic Poison",

		bar_webSprayCd = "Next Web Spray",
		bar_webSprayAfflic = " Web Spray",

		trigger_explode = "(.+) explodes.", --CHAT_MSG_RAID_BOSS_EMOTE
		trigger_explodeYou = "You explode.", --CHAT_MSG_RAID_BOSS_EMOTE
		msg_explode = " exploded, 4 Nerublings spawned!",
	}
end)


L:RegisterTranslations("zhCN", function() return {
	-- Wind汉化修复Turtle-WOW中文数据
	-- Last update: 2024-06-22
	cmd = "NerubianOverseer",

	shadowshock_cmd = "shadowshock",
    shadowshock_name = "暗影震击警报",
    shadowshock_desc = "暗影震击出现时进行警告",

    venomspit_cmd = "venomspit",
    venomspit_name = "毒液喷吐警报",
    venomspit_desc = "毒液喷吐出现时进行警告",
    
    poisoncloud_cmd = "poisoncloud",
    poisoncloud_name = "毒云警报",
    poisoncloud_desc = "毒云出现时进行警告",
    
    corrosivepoison_cmd = "corrosivepoison",
    corrosivepoison_name = "腐蚀毒药警报",
    corrosivepoison_desc = "腐蚀毒药出现时进行警告",
    
    necroticpoison_cmd = "necroticpoison",
    necroticpoison_name = "死灵之毒警报",
    necroticpoison_desc = "死灵之毒出现时进行警告",
    
    webspray_cmd = "webspray",
    webspray_name = "蛛网喷射警报",
    webspray_desc = "蛛网喷射出现时进行警告",
    
    explode_cmd = "explode",
    explode_name = "爆炸警报",
    explode_desc = "爆炸出现时进行警告",
	
	
		--750 shadow damage, 10sec CD
    bar_shadowShock = "暗影震击",
	
		--poison dot, 30sec flat
    bar_venomSpit = "毒液喷吐",


		-- -5k armor, 700dmg/5sec 30sec, poison
    bar_corrosivePoison = "腐蚀毒药",
	
		-- -90% healing, 30sec, happens on anyone, often, only warn if on tank
    bar_necroticPoison = "死灵之毒",
	
    bar_webSprayCd = "下一次蛛网喷射",
    bar_webSprayAfflic = "蛛网喷射",
	
	trigger_explode = "(.+) explodes.",--CHAT_MSG_RAID_BOSS_EMOTE
	trigger_explodeYou = "You explode.",--CHAT_MSG_RAID_BOSS_EMOTE
    msg_explode = " 爆炸了，诞生了4个小蛛魔！",
    you = "you",
} end )
local timer = {
	shadowShock = 10,
	venomSpit = 30,
	poisonCloud = 30,
	corrosivePoison = 30,
	necroticPoison = 30,
	firstWebSprayCd = 19,
	webSprayCd = 24,
	webSprayAfflic = 10,
}
local icon = {
	shadowShock = "spell_shadow_shadowbolt",
	venomSpit = "spell_nature_corrosivebreath",
	poisonCloud = "spell_nature_abolishmagic",
	corrosivePoison = "Corrosive Acid Spit",
	necroticPoison = "ability_creature_poison_03",
	webSprayCd = "spell_nature_web",
	webSprayAfflic = "inv_egg_04",

	poisonTotem = "spell_nature_poisoncleansingtotem"
}
local color = {
	shadowShock = "Black",
	venomSpit = "Green",
	corrosivePoison = "White",
	necroticPoison = "Red",
	webSprayCd = "Cyan",
	webSprayAfflic = "Orange",
}
local syncName = {
	shadowShock = "NerubOverShadowShock" .. module.revision,
	venomSpit = "NerubOverVenomSpit" .. module.revision,
	corrosivePoison = "NerubOverCorrosivePoison" .. module.revision,
	corrosivePoisonFade = "NerubOverCorrosivePoisonFade" .. module.revision,
	necroticPoison = "NerubOverNecroticPoison" .. module.revision,
	necroticPoisonFade = "NerubOverNecroticPoisonFade" .. module.revision,
	webSprayCd = "NerubOverWebSprayCd" .. module.revision,
	webSprayAfflic = "NerubOverWebSprayAfflic" .. module.revision,
	explode = "NerubOverExplode" .. module.revision,
}

function module:OnEnable()
	--self:RegisterEvent("CHAT_MSG_SAY", "Event")--Debug

	self:RegisterEvent("CHAT_MSG_RAID_BOSS_EMOTE")--trigger_explode, trigger_explodeYou

	self:RegisterCombatLog({"SPELL_DAMAGE", "SPELL_MISSED"}, "Shadow Shock", "ShadowShockEvent")
	self:RegisterCombatLog("SPELL_AURA_APPLIED", "Venom Spit", "VenomSpitEvent")
	self:RegisterCombatLog("SPELL_AURA_APPLIED", "Poison Cloud", "PoisonCloudEvent")
	self:RegisterCombatLog("SPELL_AURA_REMOVED", "Poison Cloud", "PoisonCloudFadeEvent")
	self:RegisterCombatLog("SPELL_AURA_APPLIED", "Corrosive Poison", "CorrosivePoisonEvent")
	self:RegisterCombatLog("SPELL_AURA_REMOVED", "Corrosive Poison", "CorrosivePoisonFadeEvent")
	self:RegisterCombatLog("SPELL_AURA_APPLIED", "Necrotic Poison", "NecroticPoisonEvent")
	self:RegisterCombatLog("SPELL_AURA_REMOVED", "Necrotic Poison", "NecroticPoisonFadeEvent")
	self:RegisterCombatLog("SPELL_AURA_APPLIED", "Web Spray", "WebSprayEvent")



	self:ThrottleSync(3, syncName.shadowShock)
	self:ThrottleSync(10, syncName.venomSpit)
	self:ThrottleSync(1, syncName.corrosivePoison)
	self:ThrottleSync(0, syncName.corrosivePoisonFade)
	self:ThrottleSync(1, syncName.necroticPoison)
	self:ThrottleSync(0, syncName.necroticPoisonFade)
	self:ThrottleSync(2, syncName.webSprayCd)
	self:ThrottleSync(3, syncName.webSprayAfflic)
	self:ThrottleSync(3, syncName.explode)
end

function module:OnSetup()
	self.started = nil
end

function module:OnEngage()
	if self.db.profile.shadowshock then
		self:ShadowShock()
	end

	if self.db.profile.venomspit then
		self:VenomSpit()
	end

	if self.db.profile.webspray then
		self:Bar(L["bar_webSprayCd"], timer.firstWebSprayCd, icon.webSprayCd, true, color.webSprayCd)
		self:DelayedSync(timer.firstWebSprayCd, syncName.webSprayCd)
	end
end

function module:OnDisengage()
	self:CancelScheduledEvent("webSprayCdBar")
end

function module:CHAT_MSG_RAID_BOSS_EMOTE(msg, sender)
	if string.find(msg, L["trigger_explode"]) then
		local _, _, explodePlayer, _ = string.find(msg, L["trigger_explode"])
		self:Sync(syncName.explode .. " " .. explodePlayer)

	elseif string.find(msg, L["trigger_explodeYou"]) then
		self:Sync(syncName.explode .. " " .. UnitName("Player"))
	end
end

-- combat log handlers; ev is described at RegisterCombatLog in Core.lua
function module:ShadowShockEvent(ev)
	if ev.sourceName == self.translatedName then
		self:Sync(syncName.shadowShock)
	end
end

function module:VenomSpitEvent(ev)
	if BigWigs:IsGroupMember(ev.destFlags) then
		self:Sync(syncName.venomSpit)
	end
end

function module:PoisonCloudEvent(ev)
	if ev.destGUID and ev.destGUID == UnitGUID("player") then
		self:PoisonCloud()
	end
end

function module:PoisonCloudFadeEvent(ev)
	if ev.destGUID and ev.destGUID == UnitGUID("player") then
		self:PoisonCloudFade()
	end
end

function module:CorrosivePoisonEvent(ev)
	if ev.destName and BigWigs:IsGroupMember(ev.destFlags) then
		self:Sync(syncName.corrosivePoison .. " " .. ev.destName)
	end
end

function module:CorrosivePoisonFadeEvent(ev)
	if ev.destName and BigWigs:IsGroupMember(ev.destFlags) then
		self:Sync(syncName.corrosivePoisonFade .. " " .. ev.destName)
	end
end

-- Necrotic Poison counts on the Overseer's current target (the tank) only
function module:NecroticPoisonEvent(ev)
	if ev.destName and BigWigs:TargetOf(self.translatedName) == ev.destName then
		self:Sync(syncName.necroticPoison .. " " .. ev.destName)
	end
end

function module:NecroticPoisonFadeEvent(ev)
	if ev.destName and BigWigs:IsGroupMember(ev.destFlags) then
		self:Sync(syncName.necroticPoisonFade .. " " .. ev.destName)
	end
end

function module:WebSprayEvent(ev)
	if ev.destName and BigWigs:IsGroupMember(ev.destFlags) then
		self:Sync(syncName.webSprayAfflic .. " " .. ev.destName)
	end
end

function module:BigWigs_RecvSync(sync, rest, nick)
	if sync == syncName.shadowShock and self.db.profile.shadowshock then
		self:ShadowShock()
	elseif sync == syncName.venomSpit and self.db.profile.venomspit then
		self:VenomSpit()
	elseif sync == syncName.corrosivePoison and rest and self.db.profile.corrosivepoison then
		self:CorrosivePoison(rest)
	elseif sync == syncName.corrosivePoisonFade and rest and self.db.profile.corrosivepoison then
		self:CorrosivePoisonFade(rest)
	elseif sync == syncName.necroticPoison and rest and self.db.profile.necroticpoison then
		self:NecroticPoison(rest)
	elseif sync == syncName.necroticPoisonFade and rest and self.db.profile.necroticpoison then
		self:NecroticPoisonFade(rest)
	elseif sync == syncName.webSprayAfflic and rest and self.db.profile.webspray then
		self:WebSprayAfflic(rest)
	elseif sync == syncName.webSprayCd and self.db.profile.webspray then
		self:WebSprayCd()
	elseif sync == syncName.explode and rest and self.db.profile.explode then
		self:Explode(rest)
	end
end

function module:ShadowShock()
	self:RemoveBar(L["bar_shadowShock"])
	self:Bar(L["bar_shadowShock"], timer.shadowShock, icon.shadowShock, true, color.shadowShock)
end

function module:VenomSpit()
	self:RemoveBar(L["bar_venomSpit"])
	self:Bar(L["bar_venomSpit"], timer.venomSpit, icon.venomSpit, true, color.venomSpit)

	if BigWigs:PlayerClass() == "SHAMAN" then
		self:WarningSign(icon.poisonTotem, 0.7)
	end
end

function module:PoisonCloud()
	self:WarningSign(icon.poisonCloud, timer.poisonCloud)
	self:Sound("RunAway")
end

function module:PoisonCloudFade()
	self:RemoveWarningSign(icon.poisonCloud)
end

function module:CorrosivePoison(rest)
	self:Bar(rest .. L["bar_corrosivePoison"], timer.corrosivePoison, icon.corrosivePoison, true, color.corrosivePoison)

	if BigWigs:PlayerClass() == "PALADIN" or BigWigs:PlayerClass() == "SHAMAN" or BigWigs:PlayerClass() == "DRUID" then
		self:WarningSign(icon.corrosivePoison, 0.7)
	end
end

function module:CorrosivePoisonFade(rest)
	self:RemoveBar(rest .. L["bar_corrosivePoison"])
end

function module:NecroticPoison(rest)
	self:Bar(rest .. L["bar_necroticPoison"], timer.necroticPoison, icon.necroticPoison, true, color.necroticPoison)

	if BigWigs:PlayerClass() == "PALADIN" or BigWigs:PlayerClass() == "SHAMAN" or BigWigs:PlayerClass() == "DRUID" then
		self:WarningSign(icon.necroticPoison, 0.7)
	end
end

function module:NecroticPoisonFade(rest)
	self:RemoveBar(rest .. L["bar_necroticPoison"])
end

function module:WebSprayAfflic(rest)
	self:Bar(rest .. L["bar_webSprayAfflic"], timer.webSprayAfflic, icon.webSprayAfflic, true, color.webSprayAfflic)

	self:Sync(syncName.webSprayCd)
end

function module:WebSprayCd()
	self:CancelScheduledEvent("webSprayCdBar")
	self:ScheduleRepeatingEvent("webSprayCdBar", self.WebSprayCdBar, timer.webSprayCd, self)

	self:WebSprayCdBar()
end

function module:Explode(rest)
	self:RemoveBar(rest .. L["bar_webSprayAfflic"])
	self:Message(rest .. L["msg_explode"], "Attention", false, nil, false)
end

function module:WebSprayCdBar()
	self:RemoveBar(L["bar_webSprayCd"])
	self:Bar(L["bar_webSprayCd"], timer.webSprayCd, icon.webSprayCd, true, color.webSprayCd)
end
