--[[
	The 'CHANCE' values that I'm not sure about have been defaulted to 40%
	TODO: Get real FAIL_MSG and SUCCESS_MSG for some of the tammings

	Info:
		[xxxxx] 	 = tamming itemid
		NAME 		 = name of the creature tamming item is used on
		ID 			 = mount id for storage (check out data/XML/mounts.xml)
		TYPE 		 = type of creature taming item is used on (TYPE_MONSTER/TYPE_NPC/TYPE_ACTION/TYPE_UNIQUE)
		CHANCE 		 = X/100%
		FAIL_MSG 	 = { {action (ACTION_RUN/ACTION_BREAK/ACTION_NONE/ACTION_ALL), "message"} }
		SUCCESS_MSG  = "message"
]]

local ACTION_RUN, ACTION_BREAK, ACTION_NONE, ACTION_ALL = 1, 2, 3, 4
local TYPE_MONSTER, TYPE_NPC, TYPE_ACTION, TYPE_UNIQUE = 1, 2, 3, 4

local config = {
	[13294] = 	{NAME = 'draptor',  TALENT = false, ID = 6, TYPE = TYPE_MONSTER, 	CHANCE = 25, FAIL_MSG = { {1, "The draptor has run away."}, {3, "The draptor has fled."} }, SUCCESS_MSG = "You have tamed the draptor."}, -- loot from draptor
	[13307] = 	{NAME = 'wailing widow', TALENT = false, ID = 1, 	TYPE = TYPE_MONSTER, 	CHANCE = 35, FAIL_MSG = { {1, "The widow has run away."}, {2, "The widow has eaten the sweet bait."} }, SUCCESS_MSG = "You have tamed the widow."}, -- loot from wailing widow boss
	[13293] = 	{NAME = 'midnight panther', TALENT = false, ID = 5, TYPE = TYPE_MONSTER, 	CHANCE = 20, FAIL_MSG = { {1, "The midnight panther has run away."}, {2, "The midnight panther has cut the leather whip."} }, SUCCESS_MSG = "You have tamed the midnight panther."},-- loot from ancient scarab boss in daily reward are
	[15546] = 	{NAME = 'lady bug', TALENT = false, ID = 27, TYPE = TYPE_MONSTER, CHANCE = 15, FAIL_MSG = { {1, "The ladybug got scared and ran away."}, {3, "The ladybug is trying to nibble."} }, SUCCESS_MSG = "You tame a ladybug."},-- loot from drake and behmo and grim bosses
	[13291] = 	{NAME = 'undead cavebear', TALENT = false, ID = 12, TYPE = TYPE_MONSTER, CHANCE = 5, FAIL_MSG = { {1, "The undead cavebear got scared and ran away."}, {2, "The undead cavebear has broken the maxilla maximus."}, {3, "The undead cavebear is trying to nibble."} }, SUCCESS_MSG = "You tame a undead cavebear."},-- loot from undead cavebear monster
	[13535] = 	{NAME = 'dromedary', TALENT = true, ID = 20, TYPE = TYPE_MONSTER, CHANCE = 100, FAIL_MSG = { {1, "The dromedary got scared and ran away."}, {2, "The dromedary has eaten the sugar oat."}, {3, "The dromedary is trying to nibble."}}, SUCCESS_MSG = "You tame a dromedary."},-- loot from dromedary monster
	[13298] = 	{NAME = 'Panda', TALENT = true, ID = 19, TYPE = TYPE_MONSTER, CHANCE = 50, FAIL_MSG = { {1, "The Panda got scared and ran away."}, {2, "The Panda has eaten the sugar oat."}, {3, "The Panda is trying to nibble."}}, SUCCESS_MSG = "You tame a Panda."},-- loot from dromedary monster
	[34809] = 	{NAME = 'hibernal moth', TALENT = false, ID = 131, TYPE = TYPE_MONSTER, CHANCE = 15, FAIL_MSG = { {3, "hibernal moth is trying to nibble."} }, SUCCESS_MSG = "You tame a hibernal."},-- loot from drake and behmo and grim bosses
	[15545] = 	{NAME = 'manta ray', TALENT = true, ID = 28, TYPE = TYPE_MONSTER, CHANCE = 40, FAIL_MSG = { {1, "The manta ray fled."}, {2, "No! Manta eat the foxtails!"}, {3, "The manta ray is trying to escape."} }, SUCCESS_MSG = "You have tamed the manta ray."}-- loot from Quara boss and manta ray monster
}

local function doFailAction(cid, mount, pos, item, itemEx)
	local action, effect = mount.FAIL_MSG[math.random(1, table.maxn(mount.FAIL_MSG))], CONST_ME_POFF
	if(action[1] == ACTION_RUN) then
		doRemoveCreature(itemEx.uid)
	elseif(action[1] == ACTION_BREAK) then
		effect = CONST_ME_BLOCKHIT
		doRemoveItem(item.uid, 1)
	elseif(action[1] == ACTION_ALL) then
		doRemoveCreature(itemEx.uid)
		doRemoveItem(item.uid, 1)
	end

	doSendMagicEffect(pos, effect)
	doCreatureSay(cid, action[2], TALKTYPE_MONSTER_SAY)
	return action
end

function onUse(cid, item, fromPosition, itemEx, toPosition)
	local mount = config[item.itemid]
	if(mount == nil or canPlayerRideMount(cid, mount.ID)) then
		if(mount == nil) then
			doPlayerSendCancel(cid, "You need to use it on Draptor.")
		else
			doPlayerSendCancel(cid, "You have already tamed this mount.")
		end
		doSendMagicEffect(toPosition, CONST_ME_POFF)
		return true
	end

	local rand = math.random(1, 100)
	--Monster Mount
	if(isMonster(itemEx.uid) and mount.TYPE == TYPE_MONSTER) then
		if(mount.NAME == string.lower(getCreatureName(itemEx.uid))) then
			if(rand > mount.CHANCE) then
				doFailAction(cid, mount, toPosition, item, itemEx)
				return true
			end

			doPlayerAddMount(cid, mount.ID)
			doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_ORANGE, mount.SUCCESS_MSG)

			doCreatureSay(cid, mount.SUCCESS_MSG, TALKTYPE_MONSTER_SAY)
			doGratz(cid)
			doRemoveCreature(itemEx.uid)
			addAttributePoint(cid)
			if mount.TALENT == true then
					addAttributePoint(cid)
				end

			doSendMagicEffect(toPosition, CONST_ME_POFF)
			doRemoveItem(item.uid, 1)
			return true
		end
	end

	return false
end

