
local module, L = BigWigs:ModuleDeclaration("Mossheart", "The Black Morass")

module.revision = 30029
module.combatLog = true -- triggers come from the combat log; boss death from UNIT_DIED
module.enabletrigger = module.translatedName
module.toggleoptions = {"mosscoveredhands", "entanglingroots", "dredgesickness", "rejuvenation", "bosskill"}
module.zonename = {
	AceLibrary("AceLocale-2.2"):new("BigWigs")["The Black Morass"],
	AceLibrary("Babble-Zone-2.2")["The Black Morass"],
}

L:RegisterTranslations("enUS", function() return {
	cmd = "Mossheart",

	mosscoveredhands_cmd = "mosscoveredhands",
	mosscoveredhands_name = "Moss Covered Hands Alert",
	mosscoveredhands_desc = "Warn for Moss Covered Hands",
	
	entanglingroots_cmd = "entanglingroots",
	entanglingroots_name = "Entangling Roots Alert",
	entanglingroots_desc = "Warns for Rntangling Roots",
	
	dredgesickness_cmd = "dredgesickness",
	dredgesickness_name = "Dredge Sickness Alert",
	dredgesickness_desc = "Warns for Dredge Sickness",
	
	rejuvenation_cmd = "rejuvenation",
	rejuvenation_name = "Rejuvenation Alert",
	rejuvenation_desc = "Warns for Rejuvenation",
	
	
	trigger_engage = "Who dares defile the sanctity of the morass...",--CHAT_MSG_MONSTER_YELL
	
	bar_mossCoveredHands = " Moss",
	
	trigger_entanglingRoots = "The very earth rises in defiance...",--CHAT_MSG_MONSTER_YELL
	bar_entanglingRootsCd = "Entangling Roots CD",
	
	--50% and 25%? or timed 46sec from pull and 25sec after?
	
	bar_rejuvenation = "Rejuvenation",
	msg_rejuvenation = "Mossheart gains Rejuvenation, Purge / Dispel!",
} end )


L:RegisterTranslations("zhCN", function() return {
	-- Wind汉化修复Turtle-WOW中文数据
	-- Last update: 2024-06-22
    cmd = "Mossheart",

    mosscoveredhands_cmd = "mosscoveredhands",
    mosscoveredhands_name = "苔藓覆手警报",
    mosscoveredhands_desc = "苔藓覆手出现时进行警告",
    
    entanglingroots_cmd = "entanglingroots",
    entanglingroots_name = "纠缠根须警报",
    entanglingroots_desc = "纠缠根须出现时进行警告",
    
    dredgesickness_cmd = "dredgesickness",
    dredgesickness_name = "病弱警报",
    dredgesickness_desc = "病弱出现时进行警告",
    
    rejuvenation_cmd = "rejuvenation",
    rejuvenation_name = "回春术警报",
    rejuvenation_desc = "回春术出现时进行警告",
    
    
    trigger_engage = "Who dares defile the sanctity of the morass...",--CHAT_MSG_MONSTER_YELL
    
    bar_mossCoveredHands = "苔藓",
    
    trigger_entanglingRoots = "The very earth rises in defiance...",--CHAT_MSG_MONSTER_YELL
    bar_entanglingRootsCd = "纠缠根须冷却",
    
    --50% and 25%? or timed 46sec from pull and 25sec after?
    
    bar_rejuvenation = "回春术",
    msg_rejuvenation = "莫斯哈特获得回春术，快驱散！",
    you = "you",
} end )
local timer = {
	mossCoveredHands = 180,
	entanglingRootsCd = 25,
	--dredgeSickness = 300,
	rejuvenation = 12,
}
local icon = {
	mossCoveredHands = "spell_nature_magicimmunity",
	entanglingRootsCd = "spell_nature_stranglevines",
	dredgeSickness = "spell_nature_nullifydisease",
	rejuvenation = "spell_nature_rejuvenation",
}
local color = {
	mossCoveredHands = "Black",
	entanglingRootsCd = "Red",
	dredgeSickness = "Blue",
	rejuvenation = "Green",
}
local syncName = {
	mossCoveredHands = "MossheartMossCoveredHands"..module.revision,
	mossCoveredHandsFade = "MossheartMossCoveredHandsFade"..module.revision,
	entanglingRoots = "MosshearTentanglingRoots"..module.revision,
	dredgeSickness = "MossheartDredgeSickness"..module.revision,
	rejuvenation = "MossheartRejuvenation"..module.revision,
	rejuvenationFade = "MossheartRejuvenationFade"..module.revision,
}


function module:OnEnable()
	--self:RegisterEvent("CHAT_MSG_SAY", "Event")--Debug

	self:RegisterCombatLog("SPELL_AURA_APPLIED", "Moss Covered Hands", "MossCoveredHandsEvent")
	self:RegisterCombatLog("SPELL_AURA_REMOVED", "Moss Covered Hands", "MossCoveredHandsFadeEvent")
	self:RegisterCombatLog("SPELL_AURA_APPLIED", "Dredge Sickness", "DredgeSicknessEvent")
	self:RegisterCombatLog("SPELL_AURA_APPLIED", "Rejuvenation", "RejuvenationEvent")
	self:RegisterCombatLog("SPELL_AURA_REMOVED", "Rejuvenation", "RejuvenationFadeEvent")
	
	
	
	self:RegisterEvent("CHAT_MSG_MONSTER_YELL")--trigger_engage
	
	self:ThrottleSync(1, syncName.mossCoveredHands)
	self:ThrottleSync(1, syncName.mossCoveredHandsFade)
	self:ThrottleSync(1, syncName.entanglingRoots)
	self:ThrottleSync(1, syncName.dredgeSickness)
	self:ThrottleSync(1, syncName.rejuvenation)
	self:ThrottleSync(1, syncName.rejuvenationFade)
end

function module:OnSetup()
	self.started = nil
end

function module:OnEngage()
	if self.db.profile.entanglingroots then
		self:Bar(L["bar_entanglingRootsCd"], timer.entanglingRootsCd, icon.entanglingRootsCd, true, color.entanglingRootsCd)
	end
end

function module:OnDisengage()
end

function module:CHAT_MSG_MONSTER_YELL(msg, sender)
	if UnitName("Player") == "Relar" then DEFAULT_CHAT_FRAME:AddMessage("msg: "..msg) end
	if msg == L["trigger_engage"] then
		module:SendEngageSync()
	elseif msg == L["trigger_entanglingRoots"] then
		self:Sync(syncName.entanglingRoots)
	end
end

-- combat log handlers; ev is described at RegisterCombatLog in Core.lua
function module:MossCoveredHandsEvent(ev)
	if ev.destName and BigWigs:IsGroupMember(ev.destFlags) then
		self:Sync(syncName.mossCoveredHands .. " " .. ev.destName)
	end
end

function module:MossCoveredHandsFadeEvent(ev)
	if ev.destName and BigWigs:IsGroupMember(ev.destFlags) then
		self:Sync(syncName.mossCoveredHandsFade .. " " .. ev.destName)
	end
end

function module:DredgeSicknessEvent(ev)
	if BigWigs:IsGroupMember(ev.destFlags) then
		self:Sync(syncName.dredgeSickness)
	end
end

function module:RejuvenationEvent(ev)
	if ev.destName == self.translatedName then
		self:Sync(syncName.rejuvenation)
	end
end

function module:RejuvenationFadeEvent(ev)
	if ev.destName == self.translatedName then
		self:Sync(syncName.rejuvenationFade)
	end
end


function module:BigWigs_RecvSync(sync, rest, nick)
	if sync == syncName.mossCoveredHands and rest and self.db.profile.mosscoveredhands then
		self:MossCoveredHands(rest)
	elseif sync == syncName.mossCoveredHandsFade and rest and self.db.profile.mosscoveredhands then
		self:MossCoveredHandsFade(rest)
	
	elseif sync == syncName.entanglingRoots and self.db.profile.entanglingroots then
		self:EntanglingRoots()
		
	elseif sync == syncName.dredgeSickness and self.db.profile.dredgesickness then
		self:DredgeSickness()
	
	
	elseif sync == syncName.rejuvenation and self.db.profile.rejuvenation then
		self:Rejuvenation()
	elseif sync == syncName.rejuvenationFade and self.db.profile.rejuvenation then
		self:RejuvenationFade()
	
	end
end


function module:MossCoveredHands(rest)
	self:Bar(rest..L["bar_mossCoveredHands"], timer.mossCoveredHands, icon.mossCoveredHands, true, color.mossCoveredHands)
	
	if BigWigs:PlayerClass() == "PALADIN" or BigWigs:PlayerClass() == "PRIEST" then
		self:WarningSign(icon.mossCoveredHands, 0.7)
		self:Sound("Info")
	end
end

function module:MossCoveredHandsFade(rest)
	self:RemoveBar(rest..L["bar_mossCoveredHands"])
end

function module:EntanglingRoots()
	self:RemoveBar(L["bar_entanglingRootsCd"])
	self:Bar(L["bar_entanglingRootsCd"], timer.entanglingRootsCd, icon.entanglingRootsCd, true, color.entanglingRootsCd)
	
	if BigWigs:PlayerClass() == "PALADIN" or BigWigs:PlayerClass() == "PRIEST" then
		self:WarningSign(icon.entanglingRootsCd, 0.7)
		self:Sound("Info")
	end
end

function module:DredgeSickness()
	if BigWigs:PlayerClass() == "PALADIN" or BigWigs:PlayerClass() == "PRIEST" or BigWigs:PlayerClass() == "SHAMAN" then
		self:WarningSign(icon.dredgeSickness, 0.7)
		self:Sound("Info")
	end
end

function module:Rejuvenation()
	self:Bar(L["bar_rejuvenation"], timer.rejuvenation, icon.rejuvenation, true, color.rejuvenation)
	if BigWigs:PlayerClass() == "SHAMAN" or BigWigs:PlayerClass() == "PRIEST" then
		self:WarningSign(icon.rejuvenation, timer.rejuvenation)
		self:Sound("Info")
		self:Message(L["msg_rejuvenation"], "Urgent", false, nil, false)
	end
end

function module:RejuvenationFade()
	self:RemoveBar(L["bar_rejuvenation"])
	self:RemoveWarningSign(icon.rejuvenation)
end
