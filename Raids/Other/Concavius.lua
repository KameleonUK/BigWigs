
local module, L = BigWigs:ModuleDeclaration("Concavius", "Desolace")

module.revision = 30094
module.combatLog = true -- triggers come from the combat log; boss death from UNIT_DIED
module.enabletrigger = module.translatedName
module.toggleoptions = {"addhp", -1, "shadowshock", "manaburn", "voidbolt", -1, "veilofshadow", "piercingshadow", -1, "vacuum", "bosskill"}
module.zonename = {
	AceLibrary("AceLocale-2.2"):new("BigWigs")["Outdoor Raid Bosses Zone"],
	AceLibrary("Babble-Zone-2.2")["Desolace"],
}

L:RegisterTranslations("enUS", function() return {
	cmd = "Concavius",

	addhp_cmd = "addhp",
	addhp_name = "Gozzo & Liang HP Bars",
	addhp_desc = "HP Bars for Gozzo and Liang",
	
	shadowshock_cmd = "shadowshock",
	shadowshock_name = "Shadow Shock Alert",
	shadowshock_desc = "Warn for Shadow Shock",
	
	manaburn_cmd = "manaburn",
	manaburn_name = "Mana Burn Alert",
	manaburn_desc = "Warn for Mana Burn",
	
	veilofshadow_cmd = "veilofshadow",
	veilofshadow_name = "Veil of Shadow Alert",
	veilofshadow_desc = "Warn for Veil of Shadow",
	
	voidbolt_cmd = "voidbolt",
	voidbolt_name = "Void Bolt Alert",
	voidbolt_desc = "Warn for Void Bolt",
	
	piercingshadow_cmd = "piercingshadow",
	piercingshadow_name = "Piercing Shadow Alert",
	piercingshadow_desc = "Warn for Piercing",
	
	vacuum_cmd = "vacuum",
	vacuum_name = "Vacuum Alert",
	vacuum_desc = "Warn for Vacuum",
	
	
	
	trigger_engage = "Let the void claim you...", --CHAT_MSG_MONSTER_YELL
	
		--yells "Bask in the power of the infinite void!", happens at 30%, only gains Shadowform (1)?
	
	bar_shadowShock = "Shadow Shock CD",
	msg_shadowShocking = "Concavius < 30%: No Mana Burn -> Casting Shadow Shocks and More Piercing Shadows",
	
	--Mana Burn / Disorient
	trigger_manaBurnCd = "Perish.", --CHAT_MSG_MONSTER_YELL
	bar_manaBurnCd = "Mana Burn CD",
	bar_manaBurnAfflic = "Disorient",
	msg_manaBurn3 = "Mana Burn in 3sec - Hide!",
	
	bar_veilOfShadow = "Veil of Shadow",
	msg_veilOfShadow = "Veil of Shadow - Decurse!",
	
		--2.6 - 3.2k dmg, 4.35 - 4.5sec cast, 9-12sec cd
	bar_voidBoltCd = "Void Bolt CD",
	bar_voidBoltCast = "Casting Void Bolt",
	
	bar_piercingShadowCd = "Piercing Shadow CD",
	bar_piercingShadowCast = "Casting Piercing Shadow",
	bar_piercingShadowAfflic = "Piercing Shadow",
	msg_piercingShadow = "Piercing Shadow - Decurse!",
	
		--pulls everyone to him, 30sec cd, 20sec from start, can it be avoided?
	trigger_vacuum = "Embrace the void!", --CHAT_MSG_MONSTER_YELL
	bar_vacuum = "Vacuum CD",
	
	
	--unused
			--hits the tank every 3-5 seconds for 150-200 dmg
		trigger_drainLife = "Concavius's Drain Life hits (.+) for", --CHAT_MSG_SPELL_CREATURE_VS_CREATURE_DAMAGE // CHAT_MSG_SPELL_CREATURE_VS_PARTY_DAMAGE // CHAT_MSG_SPELL_CREATURE_VS_SELF_DAMAGE
			
			--only stacks to (1)? shadow bolt hits for 150 dmg, the DoT does 40dmg per 2 seconds, doesn't stack
		trigger_shadowBoltStack_you = "You are afflicted by Shadow Bolt %((.+)%).", --CHAT_MSG_SPELL_PERIODIC_SELF_DAMAGE
		trigger_shadowBoltStack_other = "(.+) is afflicted by Shadow Bolt %((.+)%).", --CHAT_MSG_SPELL_PERIODIC_FRIENDLYPLAYER_DAMAGE // CHAT_MSG_SPELL_PERIODIC_PARTY_DAMAGE
		trigger_shadowBoltStack_fade = "Shadow Bolt fades from (.+).", --CHAT_MSG_SPELL_AURA_GONE_OTHER // CHAT_MSG_SPELL_AURA_GONE_PARTY // CHAT_MSG_SPELL_AURA_GONE_SELF
		
			--does he gain a buff? or just like to nag?
		trigger_someoneDies = "Your struggle is futile.", --CHAT_MSG_MONSTER_YELL
} end )


L:RegisterTranslations("zhCN", function() return {
	cmd = "Concavius",

	addhp_cmd = "addhp",
	addhp_name = "古祖和梁血条",
	addhp_desc = "显示古祖和梁的血条",
	
	shadowshock_cmd = "shadowshock",
	shadowshock_name = "暗影震击警报",
	shadowshock_desc = "暗影震击出现时进行警告",
	
	manaburn_cmd = "manaburn",
	manaburn_name = "法力燃烧警报",
	manaburn_desc = "法力燃烧出现时进行警告",
	
	veilofshadow_cmd = "veilofshadow",
	veilofshadow_name = "暗影迷雾警报",
	veilofshadow_desc = "暗影迷雾出现时进行警告",
	
	voidbolt_cmd = "voidbolt",
	voidbolt_name = "虚空箭警报",
	voidbolt_desc = "虚空箭出现时进行警告",
	
	piercingshadow_cmd = "piercingshadow",
	piercingshadow_name = "刺骨暗影警报",
	piercingshadow_desc = "刺骨暗影出现时进行警告",
	
	vacuum_cmd = "vacuum",
	vacuum_name = "真空警报",
	vacuum_desc = "真空出现时进行警告",
	
	
	
	trigger_engage = "Let the void claim you...", --CHAT_MSG_MONSTER_YELL
	
		--yells "Bask in the power of the infinite void!", happens at 30%, only gains Shadowform (1)?
	
	bar_shadowShock = "暗影震击冷却",
	msg_shadowShocking = "空卡维斯 < 30%: 不再使用法力燃烧 -> 施放暗影震击和更多刺骨暗影",
	
	--Mana Burn / Disorient
	trigger_manaBurnCd = "Perish.", --CHAT_MSG_MONSTER_YELL
	bar_manaBurnCd = "法力燃烧冷却",
	bar_manaBurnAfflic = "失神",
	msg_manaBurn3 = "法力燃烧将在3秒后出现 - 快躲开!",
	
	bar_veilOfShadow = "暗影迷雾",
	msg_veilOfShadow = "暗影迷雾 - 快解诅咒!",
	
		--2.6 - 3.2k dmg, 4.35 - 4.5sec cast, 9-12sec cd
	bar_voidBoltCd = "虚空箭冷却",
	bar_voidBoltCast = "正在施放虚空箭",
	
	bar_piercingShadowCd = "刺骨暗影冷却",
	bar_piercingShadowCast = "正在施放刺骨暗影",
	bar_piercingShadowAfflic = "刺骨暗影",
	msg_piercingShadow = "刺骨暗影 - 快解诅咒!",
	
		--pulls everyone to him, 30sec cd, 20sec from start, can it be avoided?
	trigger_vacuum = "Embrace the void!", --CHAT_MSG_MONSTER_YELL
	bar_vacuum = "真空冷却",
	
	
	--unused
			--hits the tank every 3-5 seconds for 150-200 dmg
		trigger_drainLife = "Concavius's Drain Life hits (.+) for", --CHAT_MSG_SPELL_CREATURE_VS_CREATURE_DAMAGE // CHAT_MSG_SPELL_CREATURE_VS_PARTY_DAMAGE // CHAT_MSG_SPELL_CREATURE_VS_SELF_DAMAGE
			
			--only stacks to (1)? shadow bolt hits for 150 dmg, the DoT does 40dmg per 2 seconds, doesn't stack
		trigger_shadowBoltStack_you = "You are afflicted by Shadow Bolt %((.+)%).", --CHAT_MSG_SPELL_PERIODIC_SELF_DAMAGE
		trigger_shadowBoltStack_other = "(.+) is afflicted by Shadow Bolt %((.+)%).", --CHAT_MSG_SPELL_PERIODIC_FRIENDLYPLAYER_DAMAGE // CHAT_MSG_SPELL_PERIODIC_PARTY_DAMAGE
		trigger_shadowBoltStack_fade = "Shadow Bolt fades from (.+).", --CHAT_MSG_SPELL_AURA_GONE_OTHER // CHAT_MSG_SPELL_AURA_GONE_PARTY // CHAT_MSG_SPELL_AURA_GONE_SELF
		
			--does he gain a buff? or just like to nag?
		trigger_someoneDies = "Your struggle is futile.", --CHAT_MSG_MONSTER_YELL
		
		["you"] = "你",
} end )
local timer = {
	shadowShock = {8,16}, --saw 8.5, 9, 15.8
	
	manaBurnCd = 30,
	manaBurnAfflic = 8,
	
	veilOfShadow = 10, --TBC
	
	voidBoltCd = {4.5,7.5}, --9 to 12sec minus 4.5sec cast time
	voidBoltCast = 4.5,
	
	piercingShadowCd_p1 = 58, --60 - 2sec cast
	piercingShadowCd_p2 = 10, --12 - 2sec cast
	piercingShadowCast = 2,
	piercingShadowAfflic = 1800,
	
	vacuum_first = 20,
	vacuum = 30,
}
local icon = {
	shadowShock = "spell_holy_prayerofshadowprotection",
	
	manaBurnCd = "spell_shadow_manaburn",
	manaBurnAfflic = "spell_shadow_manaburn",
	
	veilOfShadow = "spell_shadow_gathershadows",
	
	voidBoltCd = "spell_shadow_shadowbolt",
	voidBoltCast = "spell_shadow_shadowbolt",
	
	piercingShadow = "spell_shadow_chilltouch",
	
	vacuum = "spell_arcane_portalironforge",
	
	hpBar = "spell_holy_prayerofspirit",
}
local color = {
	shadowShock = "White",
	
	manaBurnCd = "Orange",
	manaBurnAfflic = "Red",
	
	veilOfShadow = "Black",
	
	voidBoltCd = "Cyan",
	voidBoltCast = "Blue",
	
	piercingShadowCast = "Orange",
	piercingShadowCd = "Yellow",
	piercingShadowAfflic = "Red",
	
	vacuum = "Green",
	
	hpBar = "Magenta",
}
local syncName = {
	gozzoAlive = "ConcaviusGozzoAlive"..module.revision,
	liangAlive = "ConcaviusLiangAlive"..module.revision,
	gozzoDead = "ConcaviusGozzoDead"..module.revision,
	liangDead = "ConcaviusLiangDead"..module.revision,
	
	shadowShock = "ConcaviusShadowShock"..module.revision,
	
	manaBurnCd = "ConcaviusManaBurnCd"..module.revision,
	manaBurnAfflic = "ConcaviusManaBurnAfflic"..module.revision,
	
	veilOfShadow = "ConcaviusVeilOfShadow"..module.revision,
	veilOfShadowFade = "ConcaviusVeilOfShadowFade"..module.revision,
	
	voidBolt = "ConcaviusVoidBolt"..module.revision,
	
	piercingShadowCast = "ConcaviusPiercingShadowCast"..module.revision,
	piercingShadowAfflic = "ConcaviusPiercingShadowAfflic"..module.revision,
	piercingShadowFade = "ConcaviusPiercingShadowFade"..module.revision,
	
	vacuum = "ConcaviusVacuum"..module.revision,
}

local gozzoDead = nil
local liangDead = nil
local p2 = nil
local lastPiercingShadowCast = 0
local piercingShadowCd = 0

function module:OnEnable()
	--self:RegisterEvent("CHAT_MSG_SAY", "Event")--Debug
	
	self:RegisterEvent("CHAT_MSG_MONSTER_YELL") --trigger_engage, trigger_manaBurnCd, trigger_someoneDies, trigger_tp, trigger_vacuum
	
	self:RegisterCombatLog({"SWING_DAMAGE", "SWING_MISSED", "SPELL_DAMAGE", "SPELL_CAST_START", "SPELL_CAST_SUCCESS"}, nil, "AddSeenEvent")
	self:RegisterCombatLog("SPELL_AURA_APPLIED", "Shadowform", "ShadowformEvent")
	self:RegisterCombatLog({"SPELL_CAST_SUCCESS", "SPELL_DAMAGE", "SPELL_MISSED"}, "Shadow Shock", "ShadowShockEvent")
	self:RegisterCombatLog("SPELL_AURA_APPLIED", "Mana Burn", "ManaBurnEvent")
	self:RegisterCombatLog("SPELL_AURA_APPLIED", "Veil of Shadow", "VeilOfShadowEvent")
	self:RegisterCombatLog("SPELL_AURA_REMOVED", "Veil of Shadow", "VeilOfShadowFadeEvent")
	self:RegisterCombatLog("SPELL_CAST_START", "Void Bolt", "VoidBoltEvent")
	self:RegisterCombatLog("SPELL_CAST_START", "Piercing Shadow", "PiercingShadowCastEvent")
	self:RegisterCombatLog("SPELL_AURA_APPLIED", "Piercing Shadow", "PiercingShadowEvent")
	self:RegisterCombatLog("SPELL_AURA_REMOVED", "Piercing Shadow", "PiercingShadowFadeEvent")
	self:RegisterCombatLog("UNIT_DIED", nil, "UnitDied")
	
	
	
	
	
	self:ThrottleSync(30, syncName.gozzoAlive)
	self:ThrottleSync(30, syncName.liangAlive)
	self:ThrottleSync(3, syncName.gozzoDead)
	self:ThrottleSync(3, syncName.liangDead)
	
	self:ThrottleSync(3, syncName.shadowShock)
	
	self:ThrottleSync(10, syncName.manaBurnCd)
	self:ThrottleSync(10, syncName.manaBurnAfflic)
	
	self:ThrottleSync(3, syncName.veilOfShadow)
	self:ThrottleSync(3, syncName.veilOfShadowFade)
	
	self:ThrottleSync(3, syncName.voidBolt)
	
	self:ThrottleSync(10, syncName.piercingShadowCast)
	self:ThrottleSync(10, syncName.piercingShadowAfflic)
	self:ThrottleSync(1, syncName.piercingShadowFade)
	
	self:ThrottleSync(10, syncName.vacuum)
end

function module:OnSetup()
	self.started = nil
end

function module:OnEngage()
	gozzoDead = nil
	liangDead = nil
	p2 = nil
	lastPiercingShadowCast = 0
	piercingShadowCd = timer.piercingShadowCd_p1
	
	if self.db.profile.manaburn then
		self:Bar(L["bar_manaBurnCd"], timer.manaBurnCd, icon.manaBurnCd, true, color.manaBurnCd)
		
		self:DelayedMessage(timer.manaBurnCd - 3, L["msg_manaBurn3"], "Urgent", false, nil, false)
		self:DelayedSound(timer.manaBurnCd - 3, "RunAway")
	end
	
	if self.db.profile.voidBolt then
		self:IntervalBar(L["bar_voidBoltCd"], timer.voidBoltCast + timer.voidBoltCd[1], timer.voidBoltCast + timer.voidBoltCd[2], icon.voidBolt, true, color.voidBoltCd)
	end
	
	if self.db.profile.piercingShadow then
		self:Bar(L["bar_piercingShadowCd"], piercingShadowCd + timer.piercingShadowCast, icon.piercingShadow, true, color.piercingShadowCd)
	end
	
	if self.db.profile.vacuum then
		self:Bar(L["bar_vacuum"], timer.vacuum_first, icon.vacuum, true, color.vacuum)
	end
end

function module:OnDisengage()
	self:CancelScheduledEvent("CheckAddHP")
end

function module:CHAT_MSG_MONSTER_YELL(msg, sender)
	if msg == L["trigger_engage"] then
		module:SendEngageSync()
		
	elseif msg == L["trigger_manaBurnCd"] then
		self:Sync(syncName.manaBurnCd)
		
	elseif msg == L["trigger_vacuum"] then
		self:Sync(syncName.vacuum)
	end
end

-- UNIT_DIED: Gozzo and Liang (Concavius's own death comes from the core)
function module:UnitDied(ev)	
	if ev.destName == "Gozzo" then
		self:Sync(syncName.gozzoDead)
	
	elseif ev.destName == "Liang" then
		self:Sync(syncName.liangDead)
	
	end
end

function module:CheckAddHP()
	local liangHealth
	local gozzoHealth
	
	for i=1,GetNumRaidMembers() do
		if UnitName("Raid"..i.."Target") == "Liang" then
			liangHealth = math.ceil((UnitHealth("Raid"..i.."Target") / UnitHealthMax("Raid"..i.."Target")) * 100)
		elseif UnitName("Raid"..i.."Target") == "Gozzo" then
			gozzoHealth = math.ceil((UnitHealth("Raid"..i.."Target") / UnitHealthMax("Raid"..i.."Target")) * 100)
		end
		if liangHealth and gozzoHealth then
			break
		end
	end
	
	if liangHealth then
		self.liangHP = liangHealth
		self:TriggerEvent("BigWigs_SetHPBar", self, "Liang", 100-self.liangHP)
	end
	
	if gozzoHealth then
		self.gozzoHP = gozzoHealth
		self:TriggerEvent("BigWigs_SetHPBar", self, "Gozzo", 100-self.gozzoHP)
	end
end

-- combat log handlers; ev is described at RegisterCombatLog in Core.lua
-- Gozzo or Liang showing up in the combat log means they are alive and fighting
function module:AddSeenEvent(ev)
	local gozzo = ev.sourceName == "Gozzo" or ev.destName == "Gozzo"
	local liang = ev.sourceName == "Liang" or ev.destName == "Liang"
	if gozzo and gozzoDead == nil then
		self:Sync(syncName.gozzoAlive)
	elseif liang and liangDead == nil then
		self:Sync(syncName.liangAlive)
	end
end

function module:ShadowformEvent(ev)
	if ev.destName == self.translatedName then
		self:Sync(syncName.shadowShock)
	end
end

function module:ShadowShockEvent(ev)
	if ev.sourceName == self.translatedName then
		self:Sync(syncName.shadowShock)
	end
end

function module:ManaBurnEvent(ev)
	if BigWigs:IsGroupMember(ev.destFlags) then
		self:Sync(syncName.manaBurnAfflic)
	end
end

function module:VeilOfShadowEvent(ev)
	if ev.destName and BigWigs:IsGroupMember(ev.destFlags) then
		self:Sync(syncName.veilOfShadow .. " " .. ev.destName)
	end
end

function module:VeilOfShadowFadeEvent(ev)
	if ev.destName and BigWigs:IsGroupMember(ev.destFlags) then
		self:Sync(syncName.veilOfShadowFade .. " " .. ev.destName)
	end
end

function module:VoidBoltEvent(ev)
	if ev.sourceName == self.translatedName then
		self:Sync(syncName.voidBolt)
	end
end

function module:PiercingShadowCastEvent(ev)
	if ev.sourceName == self.translatedName then
		self:Sync(syncName.piercingShadowCast)
	end
end

function module:PiercingShadowEvent(ev)
	if ev.destName and BigWigs:IsGroupMember(ev.destFlags) then
		self:Sync(syncName.piercingShadowAfflic .. " " .. ev.destName)
	end
end

function module:PiercingShadowFadeEvent(ev)
	if ev.destName and BigWigs:IsGroupMember(ev.destFlags) then
		self:Sync(syncName.piercingShadowFade .. " " .. ev.destName)
	end
end


function module:BigWigs_RecvSync(sync, rest, nick)
	if sync == syncName.gozzoAlive and self.db.profile.addhp and gozzoDead == nil then
		self:GozzoAlive()
	elseif sync == syncName.liangAlive and self.db.profile.addhp and liangDead == nil then
		self:LiangAlive()
	elseif sync == syncName.gozzoDead and self.db.profile.addhp and gozzoDead == false then
		self:GozzoDead()
	elseif sync == syncName.liangDead and self.db.profile.addhp and liangDead == false then
		self:LiangDead()
		
	elseif sync == syncName.shadowShock and self.db.profile.shadowshock then
		self:ShadowShock()
		
	elseif sync == syncName.manaBurnCd and self.db.profile.manaburn then
		self:ManaBurnCd()
	elseif sync == syncName.manaBurnAfflic and self.db.profile.manaburn then
		self:ManaBurnAfflic()
	
	elseif sync == syncName.veilOfShadow and rest and self.db.profile.veilofshadow then
		self:VeilOfShadow(rest)
	elseif sync == syncName.veilOfShadowFade and rest and self.db.profile.veilofshadow then
		self:VeilOfShadowFade(rest)
		
	elseif sync == syncName.voidBolt and self.db.profile.voidbolt then
		self:VoidBolt()
		
	elseif sync == syncName.piercingShadowCast and self.db.profile.piercingshadow then
		self:PiercingShadowCast()
	elseif sync == syncName.piercingShadowAfflic and rest and self.db.profile.piercingshadow then
		self:PiercingShadowAfflic(rest)
	elseif sync == syncName.piercingShadowFade and rest and self.db.profile.piercingshadow then
		self:PiercingShadowFade(rest)
		
	elseif sync == syncName.vacuum and self.db.profile.vacuum then
		self:Vacuum()
	end
end


function module:GozzoAlive()
	gozzoDead = false
	
	self.gozzoHP = 100
	self:TriggerEvent("BigWigs_StartHPBar", self, "Gozzo", 100, "Interface\\Icons\\"..icon.hpBar, true, color.hpBar)
	self:TriggerEvent("BigWigs_SetHPBar", self, "Gozzo", 0)
	
	self:ScheduleRepeatingEvent("CheckAddHP", self.CheckAddHP, 0.5, self)
end

function module:LiangAlive()
	liangDead = false
	
	self.liangHP = 100
	self:TriggerEvent("BigWigs_StartHPBar", self, "Liang", 100, "Interface\\Icons\\"..icon.hpBar, true, color.hpBar)
	self:TriggerEvent("BigWigs_SetHPBar", self, "Liang", 0)
	
	self:ScheduleRepeatingEvent("CheckAddHP", self.CheckAddHP, 0.5, self)
end

function module:GozzoDead()
	gozzoDead = true
	
	self:TriggerEvent("BigWigs_StopHPBar", self, "Gozzo")
	
	if liangDead == true or liangDead == nil then
		self:CancelScheduledEvent("CheckAddHP")
	end
end

function module:LiangDead()
	liangDead = true
	
	self:TriggerEvent("BigWigs_StopHPBar", self, "Liang")
	
	if gozzoDead == true or gozzoDead == nil then
		self:CancelScheduledEvent("CheckAddHP")
	end
end

function module:ShadowShock()
	if p2 == nil then
		
		p2 = true
		
		self:Message(L["msg_shadowShocking"], "Attention", false, nil, false)
		
		self:CancelDelayedMessage(L["msg_manaBurn3"])
		self:CancelDelayedSound("RunAway")
		self:CancelDelayedBar(L["bar_manaBurnCd"])
		self:RemoveBar(L["bar_manaBurnCd"])
		
		if self.db.profile.piercingshadow then
			self:CancelDelayedBar(L["bar_piercingShadowCd"])
			self:RemoveBar(L["bar_piercingShadowCd"])
			
			piercingShadowCd = timer.piercingShadowCd_p2
			
			--piercing shadow happens on 12sec timer now.
				--if less than 1sec since last cast, don't bother
					--if less than 12sec since last, recreate accurate timer -> this is the only case where we do a timer
				--if more than 12sec since last, expect him to re-cast it right now so no timer (TBC)
			if (GetTime() - lastPiercingShadowCast) < 12 and (GetTime() - lastPiercingShadowCast) > 1 then
				self:Bar(L["bar_piercingShadowCd"], 12 - (GetTime() - lastPiercingShadowCast), icon.piercingShadow, true, color.piercingShadowCd)
			end
		end
	end
	
	self:IntervalBar(L["bar_shadowShock"], timer.shadowShock[1], timer.shadowShock[2], icon.shadowShock, true, color.shadowShock)
end

function module:ManaBurnCd()
	self:CancelDelayedMessage(L["msg_manaBurn3"])
	self:CancelDelayedSound("RunAway")
	self:CancelDelayedBar(L["bar_manaBurnCd"])
	
	self:RemoveBar(L["bar_manaBurnCd"])
	
	self:WarningSign(icon.manaBurnCd, 0.7)
	self:DelayedBar(timer.manaBurnAfflic, L["bar_manaBurnCd"], timer.manaBurnCd - timer.manaBurnAfflic, icon.manaBurnCd, true, color.manaBurnCd)
	
	self:DelayedMessage(timer.manaBurnCd - 3, L["msg_manaBurn3"], "Urgent", false, nil, false)
	self:DelayedSound(timer.manaBurnCd - 3, "RunAway")
end

function module:ManaBurnAfflic()
	self:Bar(L["bar_manaBurnAfflic"], timer.manaBurnAfflic, icon.manaBurnAfflic, true, color.manaBurnAfflic)
end

function module:VeilOfShadow(rest)
	self:Bar(L["bar_veilOfShadow"].." "..rest, timer.veilOfShadow, icon.veilOfShadow, true, color.veilOfShadow)
	
	if BigWigs:PlayerClass() == "MAGE" or BigWigs:PlayerClass() == "DRUID" then
		self:Message(L["msg_veilOfShadow"], "Personal", false, nil, false)
		self:Sound("Info")
		self:WarningSign(icon.veilOfShadow, 3)
	end
end

function module:VeilOfShadowFade(rest)
	self:RemoveBar(L["bar_veilOfShadow"].." "..rest)
	self:RemoveWarningSign(icon.veilOfShadow)
end

function module:VoidBolt()
	self:RemoveBar(L["bar_voidBoltCd"])
	
	self:Bar(L["bar_voidBoltCast"], timer.voidBoltCast, icon.voidBoltCast, true, color.voidBoltCast)
	
	self:DelayedIntervalBar(timer.voidBoltCast, L["bar_voidBoltCd"], timer.voidBoltCd[1], timer.voidBoltCd[2], icon.voidBoltCd, true, color.voidBoltCd)
end

function module:PiercingShadowCast()
	self:RemoveBar(L["bar_piercingShadowCd"])
	
	self:Bar(L["bar_piercingShadowCast"], timer.piercingShadowCast, icon.piercingShadow, true, color.piercingShadowCast)
	lastPiercingShadowCast = GetTime()
	
	--piercingShadowCd varies from p1 to p2
	self:DelayedBar(timer.piercingShadowCast, L["bar_piercingShadowCd"], piercingShadowCd, icon.piercingShadow, true, color.piercingShadowCd)
end

function module:PiercingShadowAfflic(rest)
	self:Bar(L["bar_piercingShadowAfflic"].." "..rest, timer.piercingShadowAfflic, icon.piercingShadow, true, color.piercingShadowAfflic)
	
	if BigWigs:PlayerClass() == "MAGE" or BigWigs:PlayerClass() == "DRUID" then
		self:Message(L["msg_piercingShadow"], "Personal", false, nil, false)
		self:Sound("Info")
		self:WarningSign(icon.piercingShadow, 3)
	end
end

function module:PiercingShadowFade(rest)
	self:RemoveBar(L["bar_piercingShadowAfflic"].." "..rest)
	self:RemoveWarningSign(icon.piercingShadow)
end

function module:Vacuum()
	self:Bar(L["bar_vacuum"], timer.vacuum, icon.vacuum, true, color.vacuum)
end
