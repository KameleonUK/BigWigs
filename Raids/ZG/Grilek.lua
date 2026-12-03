
local module, L = BigWigs:ModuleDeclaration("Gri'lek", "Zul'Gurub")

module.revision = 30057
module.combatLog = true -- triggers come from the combat log; boss death from UNIT_DIED
module.enabletrigger = module.translatedName
module.toggleoptions = {"avatar", "puticon", "stun", "groundtremor", "roots", "sweepingstrikes", "bosskill"}

L:RegisterTranslations("enUS", function() return {
	cmd = "Grilek",
	
	avatar_cmd = "avatar",
	avatar_name = "Avatar Alert",
	avatar_desc = "Warn for Avatar.",

	puticon_cmd = "puticon",
	puticon_name = "Place Icon on Gri'lek's Target",
	puticon_desc = "Place a Raid Icon on the Player targetted by Gri'lek.",

	stun_cmd = "stun",
	stun_name = "Boss Stunned Alert",
	stun_desc = "Warn for Gri'lek is Stunned (2sec) after Avatar.",
	
	groundtremor_cmd = "groundtremor",
	groundtremor_name = "Ground Tremor Alert",
	groundtremor_desc = "Warn for Ground Tremor.",
	
	roots_cmd = "roots",
	roots_name = "Entangling Roots Alert",
	roots_desc = "Warn for Entangling Roots.",
	
	sweepingstrikes_cmd = "sweepingstrikes",
	sweepingstrikes_name = "Sweeping Strikes Alert",
	sweepingstrikes_desc = "Warn for Sweeping Strikes.",
	
	
	bar_avatarCd = "Avatar CD",
	bar_avatarDur = "Avatar!",
	msg_avatar = "Avatar - Run away from the boss!",
	
	bar_stun = "Gri'lek Stunned",
	
	bar_groundTremorCd = "Ground Tremor CD",
	bar_groundTremorDur = "Ground Tremor Stun",
	
	bar_roots = " Rooted",
	
	--untested
	bar_sweepingStrikes = "Sweeping Strikes!",
} end )


L:RegisterTranslations("zhCN", function() return {
	-- Wind汉化修复Turtle-WOW中文数据
	-- Last update: 2024-06-22
	cmd = "Grilek",
	
    avatar_cmd = "avatar",
    avatar_name = "天神下凡警报",
    avatar_desc = "天神下凡出现时进行警告。",

    puticon_cmd = "puticon",
    puticon_name = "在格里雷克的目标上放置图标",
    puticon_desc = "在格里雷克的目标玩家身上标记团队图标。",

    stun_cmd = "stun",
    stun_name = "首领昏迷警报",
    stun_desc = "格里雷克在天神下凡后昏迷（2秒）时警告。",

    groundtremor_cmd = "groundtremor",
    groundtremor_name = "地震警报",
    groundtremor_desc = "地震出现时进行警告。",
	
    roots_cmd = "roots",
    roots_name = "纠缠根须警报",
    roots_desc = "纠缠根须出现时进行警告。",

    sweepingstrikes_cmd = "sweepingstrikes",
    sweepingstrikes_name = "横扫攻击警报",
    sweepingstrikes_desc = "横扫攻击出现时进行警告。",


    bar_avatarCd = "天神下凡 CD",
    bar_avatarDur = "天神下凡！",
    msg_avatar = "天神下凡 - 远离Boss！",
	
    bar_stun = "格里雷克昏迷",

    bar_groundTremorCd = "地震 CD",
    bar_groundTremorDur = "地震昏迷",

    bar_roots = " 纠缠",
	
	--untested
    bar_sweepingStrikes = "横扫攻击！",
    you = "you",
} end )
local timer = {
	firstAvatar = 25,
	avatarCd = 10, --25s - duration
	avatarDur = 15,
	
	stun = 2,
	
	firstGroundTremor = 18,
	groundTremorCd = 18, --20s - duration
	groundTremorDur = 2,
	
	roots = 10,
	
	--does he do it on Twow?
	sweepingStrikes = 20,
}
local icon = {
	avatar = "Ability_Creature_Cursed_05",
	stun = "spell_frost_stun",
	groundTremor = "spell_nature_earthquake",
	roots = "spell_nature_stranglevines",
	
	--does he do it on Twow?
	sweepingStrikes = "ability_rogue_slicedice",
}
local color = {
	avatarCd = "White",
	avatarDur = "Cyan",
	stun = "Blue",
	groundTremor = "Black",
	roots = "Green",
	
	--does he do it on Twow?
	sweepingStrikes = "Red",
}
local syncName = {
	avatar = "GrilekAvatar"..module.revision,
	avatarOver = "GrilekAvatarStop"..module.revision,
	stun = "GrilekStun"..module.revision,
	stunFade = "GrilekStunFade"..module.revision,
	groundTremor = "GrilekGroundTremor"..module.revision,
	groundTremorFade = "GrilekGroundTremorFade"..module.revision,
	roots = "GrilekRoots"..module.revision,
	rootsFade = "GrilekRootsFade"..module.revision,
	
	--does he do it on Twow?
	sweepingStrikes = "GrilekSweepingStrikes"..module.revision,
	sweepingStrikesFade = "GrilekSweepingStrikesFade"..module.revision,
}

function module:OnEnable()
	--self:RegisterEvent("CHAT_MSG_SAY", "Event") --Debug
	
	self:RegisterCombatLog("SPELL_AURA_APPLIED", "Avatar", "AvatarEvent")
	self:RegisterCombatLog("SPELL_AURA_REMOVED", "Avatar", "AvatarFadeEvent")
	self:RegisterCombatLog("SPELL_AURA_APPLIED", "Stun", "StunEvent")
	self:RegisterCombatLog("SPELL_AURA_REMOVED", "Stun", "StunFadeEvent")
	self:RegisterCombatLog("SPELL_AURA_APPLIED", "Ground Tremor", "GroundTremorEvent")
	self:RegisterCombatLog("SPELL_AURA_REMOVED", "Ground Tremor", "GroundTremorFadeEvent")
	self:RegisterCombatLog("SPELL_AURA_APPLIED", "Entangling Roots", "RootsEvent")
	self:RegisterCombatLog("SPELL_AURA_REMOVED", "Entangling Roots", "RootsFadeEvent")
	self:RegisterCombatLog("SPELL_AURA_APPLIED", "Sweeping Strikes", "SweepingStrikesEvent")
	self:RegisterCombatLog("SPELL_AURA_REMOVED", "Sweeping Strikes", "SweepingStrikesFadeEvent")
	
	
	

	self:ThrottleSync(3, syncName.avatar)
	self:ThrottleSync(3, syncName.avatarOver)
	self:ThrottleSync(3, syncName.stun)
	self:ThrottleSync(3, syncName.stunFade)
	self:ThrottleSync(3, syncName.groundTremor)
	self:ThrottleSync(3, syncName.groundTremorFade)
	self:ThrottleSync(3, syncName.roots)
	self:ThrottleSync(0, syncName.rootsFade)
	
	--does he do it on Twow?
	self:ThrottleSync(3, syncName.sweepingStrikes)
	self:ThrottleSync(3, syncName.sweepingStrikesFade)
end

function module:OnSetup()
	self.started = nil
end

function module:OnEngage()
	if self.db.profile.avatar then
		self:Bar(L["bar_avatarCd"], timer.firstAvatar, icon.avatar, true, color.avatarCd)
	end
	
	if self.db.profile.groundtremor then
		self:Bar(L["bar_groundTremorCd"], timer.firstGroundTremor, icon.groundTremor, true, color.groundTremor)
	end
	
	if self.db.profile.puticon then
		self:ScheduleRepeatingEvent("grilekTargetCheck", self.GrilekTarget, 0.5, self)
	end
end

function module:OnDisengage()
	self:CancelScheduledEvent("grilekTargetCheck")
end

function module:GrilekTarget()
	-- the boss's target (its tank) gets the mark, read from any token that shows the boss
	if IsRaidLeader() or IsRaidOfficer() then
		local token = BigWigs:FindUnit("Gri'lek")
		if token and UnitExists(token .. "target") and GetRaidTargetIndex(token .. "target") ~= 8 then
			SetRaidTarget(token .. "target", 8)
		end
	end
end

-- combat log handlers; ev is described at RegisterCombatLog in Core.lua
function module:AvatarEvent(ev)
	if ev.destName == self.translatedName then
		self:Sync(syncName.avatar)
	end
end

function module:AvatarFadeEvent(ev)
	if ev.destName == self.translatedName then
		self:Sync(syncName.avatarOver)
	end
end

function module:StunEvent(ev)
	if ev.destName == self.translatedName then
		self:Sync(syncName.stun)
	end
end

function module:StunFadeEvent(ev)
	if ev.destName == self.translatedName then
		self:Sync(syncName.stunFade)
	end
end

function module:GroundTremorEvent(ev)
	if BigWigs:IsGroupMember(ev.destFlags) then
		self:Sync(syncName.groundTremor)
	end
end

function module:GroundTremorFadeEvent(ev)
	if BigWigs:IsGroupMember(ev.destFlags) then
		self:Sync(syncName.groundTremorFade)
	end
end

function module:RootsEvent(ev)
	if ev.destName and BigWigs:IsGroupMember(ev.destFlags) then
		self:Sync(syncName.roots .. " " .. ev.destName)
	end
end

function module:RootsFadeEvent(ev)
	if ev.destName and BigWigs:IsGroupMember(ev.destFlags) then
		self:Sync(syncName.rootsFade .. " " .. ev.destName)
	end
end

function module:SweepingStrikesEvent(ev)
	if ev.destName == self.translatedName then
		self:Sync(syncName.sweepingStrikes)
	end
end

function module:SweepingStrikesFadeEvent(ev)
	if ev.destName == self.translatedName then
		self:Sync(syncName.sweepingStrikesFade)
	end
end


function module:BigWigs_RecvSync(sync, rest, nick)
	if sync == syncName.avatar and self.db.profile.avatar then
		self:Avatar()
	elseif sync == syncName.avatarOver and self.db.profile.avatar then
		self:AvatarOver()
		
	elseif sync == syncName.stun and self.db.profile.stun then
		self:Stun()
	elseif sync == syncName.stunFade and self.db.profile.stun then
		self:StunFade()
		
	elseif sync == syncName.groundTremor and self.db.profile.groundtremor then
		self:GroundTremor()
	elseif sync == syncName.groundTremorFade and self.db.profile.groundtremor then
		self:GroundTremorFade()
		
	elseif sync == syncName.roots and rest and self.db.profile.roots then
		self:Roots(rest)
	elseif sync == syncName.rootsFade and rest and self.db.profile.roots then
		self:RootsFade(rest)
		
	elseif sync == syncName.sweepingStrikes and self.db.profile.sweepingstrikes then
		self:SweepingStrikes()
	elseif sync == syncName.sweepingStrikesFade and self.db.profile.sweepingstrikes then
		self:SweepingStrikesFade()
	end
end


function module:Avatar()
	self:RemoveBar(L["bar_avatarCd"])
	
	self:Bar(L["bar_avatarDur"], timer.avatarDur, icon.avatar, true, color.avatarDur)
	self:Message(L["msg_avatar"], "Urgent", false, nil, false)
	self:WarningSign(icon.avatar, 1)
	self:Sound("RunAway")
end

function module:AvatarOver()
	self:RemoveBar(L["bar_avatarDur"])
	self:Bar(L["bar_avatarCd"], timer.avatarCd, icon.avatar, true, color.avatarCd)
end

function module:Stun()
	self:Bar(L["bar_stun"], timer.stun, icon.stun, true, color.stun)
end

function module:StunFade()
	self:RemoveBar(L["bar_stun"])
end

function module:GroundTremor()
	self:RemoveBar(L["bar_groundTremorCd"])
	self:Bar(L["bar_groundTremorDur"], timer.groundTremorDur, icon.groundTremor, true, color.groundTremor)
end

function module:GroundTremorFade()
	self:RemoveBar(L["bar_groundTremorDur"])
	self:Bar(L["bar_groundTremorCd"], timer.groundTremorCd, icon.groundTremor, true, color.groundTremor)
end

function module:Roots(rest)
	self:Bar(rest..L["bar_roots"], timer.roots, icon.roots, true, color.roots)
	
	if BigWigs:PlayerClass() == "PALADIN" or BigWigs:PlayerClass() == "PRIEST" then
		self:WarningSign(icon.roots, 0.7)
		self:Sound("Info")
	end
end

function module:RootsFade(rest)
	self:RemoveBar(rest..L["bar_roots"])
end

function module:SweepingStrikes()
	self:Bar(L["bar_sweepingStrikes"], timer.sweepingStrikes, icon.sweepingStrikes, true, color.sweepingStrikes)
	
	if BigWigs:PlayerClass() == "WARRIOR" or BigWigs:PlayerClass() == "PALADIN" or BigWigs:PlayerClass() == "ROGUE" or BigWigs:PlayerClass() == "SHAMAN" or BigWigs:PlayerClass() == "DRUID" then
		self:WarningSign(icon.sweepingStrikes, 1)
		self:Sound("Beware")
	end
end

function module:SweepingStrikesFade()
	self:RemoveBar(L["bar_sweepingStrikes"])
end
