
local module, L = BigWigs:ModuleDeclaration("Anubisath Sentinel", "Ahn'Qiraj")

module.revision = 30082
module.combatLog = true -- reflections and deaths from the combat log; the ability auras (never logged) from unit tokens
module.enabletrigger = module.translatedName
module.toggleoptions = {"abilities", "selfreflect"}
module.trashMod = true
module.defaultDB = {
	bosskill = nil,
}

L:RegisterTranslations("enUS", function() return {
	cmd = "Sentinel",
	
	abilities_cmd = "abilities",
	abilities_name = "Abilities Alert",
	abilities_desc = "Warn for Abilities",
	
	selfreflect_cmd = "selfreflect",
	selfreflect_name = "Reflecting Spells on Self Alert",
	selfreflect_desc = "Warn for Spells being Reflected back at you.",
	
	
	bar_knockBack = " has Knockback",
    buffIcon_knockBack = "Interface\\Icons\\Ability_UpgradeMoonGlaive",
	
	bar_manaBurn = " has Mana Burn",
    buffIcon_manaBurn = "Interface\\Icons\\Spell_Shadow_ManaBurn",
	
	bar_mending = " has Mending",
    buffIcon_mending = "Interface\\Icons\\Spell_Nature_ResistNature",
	
	bar_mortalStrike = " has Mortal Strike",
    buffIcon_mortalStrike = "Interface\\Icons\\Ability_Warrior_SavageBlow",
	
	bar_shadowStorm = " has Shadow Storm",
    buffIcon_shadowStorm = "Interface\\Icons\\Spell_Shadow_Haunting",
	
	bar_thorns = " has Thorns",
    buffIcon_thorns = "Interface\\Icons\\Spell_Nature_Thorns",
	
	bar_thunderClap = " has Thunderclap",
	buffIcon_thunderClap = "Interface\\Icons\\Ability_ThunderClap",   

	bar_fireArcaneReflect = " reflect Fire & Arcane",
		--not used for TurtleWoW
	--buffIcon_fireArcaneReflect = "nil",
	
	bar_shadowFrostReflect = " reflect Shadow & Frost",
		--not used for TurtleWoW
	--buffIcon_shadowFrostReflect = "Interface\\Icons\\Spell_Arcane_Blink",
	
	msg_selfReflect = "STOP KILLING YOURSELF!",
	
	["You have slain %s!"] = true,
} end )


L:RegisterTranslations("zhCN", function() return {
	-- Wind汉化修复Turtle-WOW中文数据
	-- Last update: 2024-06-22
    cmd = "Sentinel",

    abilities_cmd = "abilities",
    abilities_name = "技能警报",
    abilities_desc = "技能出现时进行警告",

    selfreflect_cmd = "selfreflect",
    selfreflect_name = "自身反射法术警报",
    selfreflect_desc = "当法术被反射回自己时进行警告",


    bar_knockBack = " 有击退",
    buffIcon_knockBack = "Interface\\Icons\\Ability_UpgradeMoonGlaive",

    bar_manaBurn = " 有法力燃烧",
    buffIcon_manaBurn = "Interface\\Icons\\Spell_Shadow_ManaBurn",

    bar_mending = " 有治愈",
    buffIcon_mending = "Interface\\Icons\\Spell_Nature_ResistNature",

    bar_mortalStrike = " 有致死打击",
    buffIcon_mortalStrike = "Interface\\Icons\\Ability_Warrior_SavageBlow",

    bar_shadowStorm = " 有暗影风暴",
    buffIcon_shadowStorm = "Interface\\Icons\\Spell_Shadow_Haunting",

    bar_thorns = " 有荆棘术",
    buffIcon_thorns = "Interface\\Icons\\Spell_Nature_Thorns",

    bar_thunderClap = " 有雷霆一击",
    buffIcon_thunderClap = "Interface\\Icons\\Ability_ThunderClap",

    bar_fireArcaneReflect = " 反射火焰 & 奥术",
        --not used for TurtleWoW
    --buffIcon_fireArcaneReflect = "nil",
    
    bar_shadowFrostReflect = " 反射暗影 & 冰霜",
        --not used for TurtleWoW
    --buffIcon_shadowFrostReflect = "Interface\\Icons\\Spell_Arcane_Blink",
    
    msg_selfReflect = "停止自残！",
    
    ["You have slain %s!"] = "你杀死了%s！",
} end )
local timer = {
	knockBack = 600,
	manaBurn = 600,
	mending = 600,
	mortalStrike = 600,
	shadowStorm = 600,
	thorns = 600,
	thunderClap = 600,
	fireArcaneReflect = 600,
	shadowFrostReflect = 600,
}
local icon = {
	knockBack = "Inv_Gauntlets_05",
	manaBurn = "Spell_Shadow_Manaburn",
	mending = "spell_nature_resistnature",
	mortalStrike = "ability_warrior_savageblow",
	shadowStorm = "spell_shadow_shadowbolt",
	thorns = "Spell_Nature_Thorns",
	thunderClap = "Ability_ThunderClap",
	fireArcaneReflect = "spell_arcane_portaldarnassus",
	shadowFrostReflect = "spell_arcane_portalundercity",
}
local color = {
	knockBack = "yellow",
	manaBurn = "red",
	mending = "green",
	mortalStrike = "yellow",
	shadowStorm = "red",
	thorns = "orange",
	thunderClap = "orange",
	fireArcaneReflect = "yellow",
	shadowFrostReflect = "yellow",
}
local syncName = {
	knockBack = "SentinelKnockback"..module.revision,
	manaBurn = "SentinelManaburn"..module.revision,
	mending = "SentinelMend"..module.revision,
	mortalStrike = "SentinelMortalstrike"..module.revision,
	shadowStorm = "SentinelShadowstorm"..module.revision,
	thorns = "SentinelThorns"..module.revision,
	thunderClap = "SentinelThunderclap"..module.revision,
	fireArcaneReflect = "SentinelArcref2"..module.revision,
	shadowFrostReflect = "SentinelSharef2"..module.revision,
	
	addDead = "SentinelAddDead"..module.revision,
}

-- Each Sentinel in a pack gets one of nine abilities, a permanent aura put on it when the pack is pulled
-- (server script mob_anubisath_sentinel.cpp). When one dies, every survivor gains its aura as well.
-- The auras never show in the combat log, so they are read from any unit token that shows a Sentinel.
-- preset: the mark the raid leader or an officer puts on an unmarked Sentinel with that ability
local abilities = {
	{ key = "knockBack",          spellId = 21737, preset = 2 },
	{ key = "manaBurn",           spellId = 812,   preset = 4 },
	{ key = "mending",            spellId = 2147,  preset = 8 },
	{ key = "mortalStrike",       spellId = 9347,  preset = 6 },
	{ key = "thorns",             spellId = 25777, preset = 7 },
	{ key = "thunderClap",        spellId = 2834,  preset = 3 },
	{ key = "shadowStorm",        spellId = 2148,  preset = 5 },
	{ key = "fireArcaneReflect",  spellId = 13022 },
	{ key = "shadowFrostReflect", spellId = 19595, preset = 1 },
}
local abilityByKey = {}
local abilityBySync = {}
for _, a in ipairs(abilities) do
	a.sync = syncName[a.key]
	abilityByKey[a.key] = a
	abilityBySync[a.sync] = a
end

local markName = { "Star", "Circle", "Diamond", "Triangle", "Moon", "Square", "Cross", "Skull" }
local noMark = "NoIcon" -- what every version sends for an unmarked Sentinel
local markIndex = {}
for i, name in ipairs(markName) do
	markIndex[name] = i
end

local unmarkedWait = 2  -- seconds to give the raid leader to mark a Sentinel before reporting it unmarked
local deadMarkWait = 3  -- seconds to ignore late reports about a Sentinel that just died

local shown = {}      -- ["<ability key> <mark name>"] = true: bar up
local sent = {}       -- same keys: reports we sent
local units = {}      -- [guid] = { mark, seen = when first seen unmarked, marking = when we marked it, dead = true }
local deadMarks = {}  -- [mark name] = when the Sentinel wearing it died
local addDead = 0

local function MarkText(index)
	return markName[index or 0] or noMark
end

function module:OnEnable()
	--self:RegisterEvent("CHAT_MSG_SAY", "Event")--Debug

	self:RegisterCombatLog("SPELL_MISSED", nil, "ReflectEvent")
	self:RegisterCombatLog("UNIT_DIED", nil, "UnitDied")

	-- the ability auras, read straight from any token that shows a Sentinel
	self:RegisterEvent("UNIT_AURA")
	self:RegisterEvent("PLAYER_TARGET_CHANGED")
	self:RegisterEvent("UPDATE_MOUSEOVER_UNIT")
	self:RegisterEvent("NAME_PLATE_UNIT_ADDED")
	self:RegisterEvent("RAID_TARGET_UPDATE")

	-- Throttles go by sync name alone, and after a death several Sentinels share an ability,
	-- so these are not throttled: each client sends an ability and mark once (see Report).
	for _, a in ipairs(abilities) do
		self:ThrottleSync(0, a.sync)
	end

	self:ThrottleSync(3, syncName.addDead)
end

function module:OnSetup()
	self.started = nil
end

function module:OnEngage()
	self:ResetAllBars()
	addDead = 0

	self:ScheduleRepeatingEvent("SentinelScan", self.Scan, 1, self)
	self:Scan()
end

function module:ResetAllBars()
	-- "No Icon" and "X" are names older versions used for unmarked and cross-marked Sentinels
	local names = { noMark, "No Icon", "X" }
	for _, name in ipairs(markName) do
		table.insert(names, name)
	end
	for _, a in ipairs(abilities) do
		for _, name in ipairs(names) do
			self:RemoveBar(name .. L["bar_" .. a.key])
		end
	end
	shown = {}
	sent = {}
	units = {}
	deadMarks = {}
end

function module:OnDisengage()
	self:ResetAllBars()
	self:CancelScheduledEvent("SentinelScan")
end

------------------------------
--      Aura detection      --
------------------------------

function module:Unit(guid)
	local unit = units[guid]
	if not unit then
		unit = {}
		units[guid] = unit
	end
	return unit
end

-- pass: optional table of GUIDs already checked in this scan
function module:CheckUnit(token, pass)
	if not self.engaged or not UnitExists(token) or UnitName(token) ~= self.translatedName or UnitIsDead(token) then
		return
	end
	local guid = UnitGUID(token)
	if not guid then
		return
	end
	if pass then
		if pass[guid] then
			return
		end
		pass[guid] = true
	end
	local unit = self:Unit(guid)
	if unit.dead then
		return
	end

	local found = {}
	for _, a in ipairs(abilities) do
		if C_UnitAuras.GetUnitAuraBySpellID(token, a.spellId) then
			table.insert(found, a)
		end
	end
	if table.getn(found) == 0 then
		return
	end

	local mark = GetRaidTargetIndex(token)
	if mark == 0 then
		mark = nil
	end
	unit.mark = mark
	if not mark then
		self:AutoMark(token, unit, found)
		unit.seen = unit.seen or GetTime()
		if GetTime() - unit.seen < unmarkedWait then
			return
		end
	end
	local text = MarkText(mark)
	for _, a in ipairs(found) do
		self:Report(a, text)
	end
end

-- The raid leader or an officer marks an unmarked Sentinel with its ability's usual mark,
-- unless that mark is already on something in view.
function module:AutoMark(token, unit, found)
	if not (IsRaidLeader() or IsRaidOfficer()) or string.find(token, "^mark") then
		return
	end
	if unit.marking and GetTime() - unit.marking < unmarkedWait then
		return
	end
	for _, a in ipairs(found) do
		if a.preset and not UnitExists("mark" .. a.preset) then
			unit.marking = GetTime()
			SetRaidTarget(token, a.preset)
			return
		end
	end
end

-- tell the raid once per ability and mark; everyone (us too) shows it from the sync
function module:Report(a, text)
	local key = a.key .. " " .. text
	if shown[key] or sent[key] then
		return
	end
	sent[key] = true
	self:Sync(a.sync .. " " .. text)
end

function module:Scan()
	if not self.engaged then
		return
	end
	local pass = {}
	self:CheckUnit("target", pass)
	for i = 1, 8 do
		self:CheckUnit("mark" .. i, pass)
	end
	for i = 1, 40 do
		self:CheckUnit("nameplate" .. i, pass)
	end
	for i = 1, GetNumRaidMembers() do
		self:CheckUnit("raid" .. i .. "target", pass)
	end
end

function module:UNIT_AURA(unit)
	if self.engaged and unit and (unit == "target" or unit == "mouseover" or string.find(unit, "^mark") or string.find(unit, "^nameplate")) then
		self:CheckUnit(unit)
	end
end

function module:PLAYER_TARGET_CHANGED()
	self:CheckUnit("target")
end

function module:UPDATE_MOUSEOVER_UNIT()
	self:CheckUnit("mouseover")
end

function module:NAME_PLATE_UNIT_ADDED(unit)
	self:CheckUnit(unit)
end

function module:RAID_TARGET_UPDATE()
	for i = 1, 8 do
		self:CheckUnit("mark" .. i)
	end
end

------------------------------
--    Combat log handlers   --
------------------------------
-- ev is described at RegisterCombatLog in Core.lua

-- UNIT_DIED: counts the pack (a kill never ended this module, and still doesn't). The dead Sentinel's
-- abilities pass to the survivors, so its bars go and the survivors are checked again.
function module:UnitDied(ev)
	if ev.destName ~= self.translatedName then
		return
	end
	addDead = addDead + 1
	if addDead <= 4 then
		self:Sync(syncName.addDead .. " " .. addDead)
	end
	-- the mark from the combat log, or else the one the scan last saw on it
	local mark = BigWigs:RaidFlagsToMark(ev.destRaidFlags)
	if ev.destGUID then
		local unit = self:Unit(ev.destGUID)
		unit.dead = true
		if not mark or mark == 0 then
			mark = unit.mark
		end
	end
	if mark and mark > 0 then
		self:ClearMark(MarkText(mark))
	end
	self:ScheduleEvent("SentinelRescan", self.Scan, 0.5, self)
end

function module:BossUnitDied(ev)
end

local fireArcane = { ["Moonfire"] = true, ["Scorch"] = true, ["Flame Shock"] = true, ["Fireball"] = true, ["Flame Lash"] = true, ["Detect Magic"] = true }
local shadowFrost = { ["Shadow Word: Pain"] = true, ["Corruption"] = true, ["Frostbolt"] = true, ["Frost Shock"] = true }

-- A spell reflected by a Sentinel. The aura scan finds the reflections too; this is a second source,
-- used only for marked Sentinels (the scan gives the raid leader time to mark unmarked ones).
function module:ReflectEvent(ev)
	if ev.missType ~= "REFLECT" or ev.destName ~= self.translatedName then
		return
	end
	local spell = ev.spellName or ""
	if ev.sourceGUID and ev.sourceGUID == UnitGUID("player") and self.db.profile.selfreflect and spell ~= "Elemental Vulnerability" and spell ~= "Fire Strike" then
		self:SelfReflect()
	end
	local mark = BigWigs:RaidFlagsToMark(ev.destRaidFlags)
	if not mark or mark == 0 then
		return
	end
	local school = ev.school
	if school == 4 or school == 64 or fireArcane[spell] then
		self:Report(abilityByKey.fireArcaneReflect, MarkText(mark))
	elseif school == 16 or school == 32 or shadowFrost[spell] then
		self:Report(abilityByKey.shadowFrostReflect, MarkText(mark))
	end
end

------------------------------
--      Sync and alerts     --
------------------------------

function module:BigWigs_RecvSync(sync, rest, nick)
	local a = abilityBySync[sync]
	if a and rest and rest ~= "" then
		if rest == "No Icon" then
			rest = noMark
		end
		self:ShowAbility(a, rest)
	elseif sync == syncName.addDead and rest then
		self:AddDead(rest)
	end
end

function module:ShowAbility(a, text)
	local key = a.key .. " " .. text
	if shown[key] then
		return
	end
	if deadMarks[text] and GetTime() - deadMarks[text] < deadMarkWait then
		return -- a late report about the Sentinel that just died
	end
	shown[key] = true

	if self.db.profile.abilities then
		self:Bar(text .. L["bar_" .. a.key], timer[a.key], icon[a.key], true, color[a.key])
		if a.key == "manaBurn" and self:IsOnMe(text) then
			self:Message("Mana Burn - Pull " .. text .. " Away!", "Urgent", false, nil, false)
		elseif a.key == "shadowStorm" and self:IsOnMe(text) then
			self:Message("Shadow Storm - Stack " .. text .. " on Casters!", "Urgent", false, nil, false)
		end
	end
end

-- a Sentinel died: drop its bars, so they can come back if its mark goes on another Sentinel
function module:ClearMark(text)
	deadMarks[text] = GetTime()
	for _, a in ipairs(abilities) do
		local key = a.key .. " " .. text
		if shown[key] then
			self:RemoveBar(text .. L["bar_" .. a.key])
		end
		shown[key] = nil
		sent[key] = nil
	end
end

-- is the Sentinel wearing this mark attacking you?
function module:IsOnMe(text)
	local token
	local index = markIndex[text]
	if index and UnitExists("mark" .. index) then
		token = "mark" .. index
	elseif UnitName("target") == self.translatedName and MarkText(GetRaidTargetIndex("target")) == text then
		token = "target"
	end
	return token ~= nil and UnitIsUnit(token .. "target", "player")
end

function module:SelfReflect()
	self:Message(L["msg_selfReflect"], "Personal", false, nil, false)
	self:Sound("Beware")
end

function module:AddDead(rest)
	if tonumber(rest) == 4 then
		self:SendBossDeathSync()
		self:TriggerEvent("BigWigs_RebootModule", module.translatedName)
	end
end
