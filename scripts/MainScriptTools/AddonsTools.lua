------------------------------------------------------------------------------------------------------------------------------------------------
--- VARIABLES
------------------------------------------------------------------------------------------------------------------------------------------------
---------------------------------------------------------------------
---------------------------------------------------------------------
---------------------------------------------------------------------
---------------------------------------------------------------------
---------------------------------------------------------------------
---------------------------------------------------------------------
---------------------------------------------------------------------
---------------------------------------------------------------------
---------------------------------------------------------------------
---------------------------------------------------------------------
---------------------------------------------------------------------
--- ADDONSTOOLS v 4.0 -- ADDONSTOOLS--- ADDONSTOOLS v 4.0 --
---------------------------------------------------------------------
---------------------------------------------------------------------
---------------------------------------------------------------------
---------------------------------------------------------------------

local wtDDQDButton
local shardName
local access = false
local first = true
local time
local layer = 0
local line = 2
local className
local work = false

--------------------------------------------------------------------------------
--- DDQD
--------------------------------------------------------------------------------

--- OnGetShard
function OnGetShard()
	shardName = mission.GetShardName()
	if shardName == "Legendary" or shardName == "Revolution" then
		access = true
	end
end

--- OnButtonDDQD
function OnButtonDDQD ( )
	if DnD.IsDragging() then return end
	if not access then
		if first then
			time = mission.GetWorldTimeHMS()
			LogToChat(time.h.."."..time.m..":"..time.s.." Addon running")
			first = false
		elseif not first and not work then
			time = mission.GetWorldTimeHMS()
			LogToChat(time.h.."."..time.m..":"..time.s.." Addon works")
			work = true
		elseif not first and work then
			work = false
			time = mission.GetWorldTimeHMS()
			LogToChat(time.h.."."..time.m..":"..time.s.." Addon stoped")
		end
	else
		time = mission.GetWorldTimeHMS()
		LogToChat(time.h.."."..time.m..":"..time.s.." Error!!! Addon is not running")
	end
end

--- OnBarriersChanged
function OnBarriersChanged()
	local talentInfo = avatar.GetBaseTalentInfo( layer, line )
	if work then
		if talentInfo.currentRank > 0 then
			avatar.StoreBaseTalent( layer, line )
			avatar.ClearStoredTalents()
			avatar.StoreBaseTalent( layer, line )
			avatar.ApplyStoredTalents()
		else
			avatar.StoreBaseTalent( layer, line )
			avatar.ApplyStoredTalents()
			avatar.StoreBaseTalent( layer, line )
			avatar.ClearStoredTalents()
		end
	end
end

--------------------------------------------------------------------------------
--- INITIALIZATION
--------------------------------------------------------------------------------
--- Init
function Init()
	LogInfo(mission.GetShardName())
	time = mission.GetWorldTimeHMS()
	wtDDQDButton = mainForm:GetChildChecked( "DDQDButton", false )
	DnD:Init( wtDDQDButton, wtDDQDButton, true)
	OnGetShard()
	common.RegisterReactionHandler( OnButtonDDQD, "ButtonDDQD" )
	className = avatar.GetClass()
	if className == "PALADIN" then
		time = mission.GetWorldTimeHMS()
		common.RegisterEventHandler( OnBarriersChanged, "EVENT_AVATAR_BARRIERS_CHANGED")
		LogToChat(time.h.."."..time.m..":"..time.s.." Dobro pogalovat' na server Legendary")
	else
		wtDDQDButton:Show(false)
	end
end

Init()
