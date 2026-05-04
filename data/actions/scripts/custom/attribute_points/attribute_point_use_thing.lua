local config = {
	-- attribute point 1 - dragon
	[51001] = {	-- item UID
		storage = PlayerStorageKeys.attribute_point_use_thing_1
	},
	-- attribute point 2 - waild widow
	[51002] = {	-- item UID
		storage = PlayerStorageKeys.attribute_point_use_thing_2
	},
	-- attribute point 3 - hero
	[51003] = {	-- item UID
		storage = PlayerStorageKeys.attribute_point_use_thing_3
	},
	-- attribute point 4 - hydra
	[51004] = {	-- item UID
		storage = PlayerStorageKeys.attribute_point_use_thing_4
	},
	-- attribute point 5 - bog raider
	[51005] = {	-- item UID
		storage = PlayerStorageKeys.attribute_point_use_thing_5
	},
	-- attribute point 6 - orc
	[51006] = {	-- item UID
		storage = PlayerStorageKeys.attribute_point_use_thing_6
	},
	-- attribute point 7 - necro
	[51007] = {	-- item UID
		storage = PlayerStorageKeys.attribute_point_use_thing_7
	},
	-- attribute point 8 - serpent spawn
	[51008] = {	-- item UID
		storage = PlayerStorageKeys.attribute_point_use_thing_8
	},
	-- attribute point 9 - fury
	[51009] = {	-- item UID
		storage = PlayerStorageKeys.attribute_point_use_thing_9
	},
	-- attribute point 10 - warlock
	[51010] = {	-- item UID
		storage = PlayerStorageKeys.attribute_point_use_thing_10
	},
	-- attribute point 11 - banshee
	[51011] = {	-- item UID
		storage = PlayerStorageKeys.attribute_point_use_thing_11
	},
	-- attribute point 12 - draken
	[51012] = {	-- item UID
		storage = PlayerStorageKeys.attribute_point_use_thing_12
	},
	-- attribute point 13 - pairt island
	[51013] = {	-- item UID
		storage = PlayerStorageKeys.attribute_point_use_thing_13
	},
	-- attribute point 14 - undead dragon
	[51014] = {	-- item UID
		storage = PlayerStorageKeys.attribute_point_use_thing_14
	},
	-- attribute point 15 - behemothe
	[51015] = {	-- item UID
		storage = PlayerStorageKeys.attribute_point_use_thing_15
	},
	-- attribute point 16 - lizard quest
	[51016] = {	-- item UID
		storage = PlayerStorageKeys.attribute_point_use_thing_16
	},
	-- attribute point 17 - grim quest
	[51017] = {	-- item UID
		storage = PlayerStorageKeys.attribute_point_use_thing_17
	},
	-- attribute point 18 - lich
	[51018] = {	-- item UID
		storage = PlayerStorageKeys.attribute_point_use_thing_18
	},
	-- attribute point 19 - hellfire fighter
	[51019] = {	-- item UID
		storage = PlayerStorageKeys.attribute_point_use_thing_19
	},
	-- attribute point 20 - Dark lord
	[51020] = {	-- item UID
		storage = PlayerStorageKeys.attribute_point_use_thing_20
	},
	-- attribute point 21 - 2st spitter island
	[51021] = {	-- item UID
		storage = PlayerStorageKeys.attribute_point_use_thing_21
	},
	-- attribute point 22 - hideous fungus
	[51022] = {	-- item UID
		storage = PlayerStorageKeys.attribute_point_use_thing_22
	},
	-- attribute point 23 - servant
	[51023] = {	-- item UID
		storage = PlayerStorageKeys.attribute_point_use_thing_23
	},
	-- attribute point 24 - Plaguesmith
	[51024] = {	-- item UID
		storage = PlayerStorageKeys.attribute_point_use_thing_24
	},
	-- attribute point 25 - elite spider
	[51025] = {	-- item UID
		storage = PlayerStorageKeys.attribute_point_use_thing_25
	},
	-- attribute point 26 - Vexclaw 
	[51026] = {	-- item UID
		storage = PlayerStorageKeys.attribute_point_use_thing_26
	},
	-- attribute point 27 - Defiler
	[51027] = {	-- item UID
		storage = PlayerStorageKeys.attribute_point_use_thing_27
	},
	-- attribute point 28 - demon
	[51028] = {	-- item UID
		storage = PlayerStorageKeys.attribute_point_use_thing_28
	},
	-- attribute point 29 - dark sorc
	[51029] = {	-- item UID
		storage = PlayerStorageKeys.attribute_point_use_thing_29
	},
	-- attribute point 30 - roushmaal island
	[51030] = {	-- item UID
		storage = PlayerStorageKeys.attribute_point_use_thing_30
	},
	-- attribute point 31 - Azura island
	[51031] = {	-- item UID
		storage = PlayerStorageKeys.attribute_point_use_thing_31
	}
}

function onUse(cid, item, fromPosition, itemEx, toPosition)
	if isPlayer(cid) then
		local item_uid = config[item.uid]
		if item_uid then
			if getPlayerStorageValue(cid, item_uid.storage) <= 0 then
				addAttributePoint(cid)
				doSendMagicEffect(getPlayerPosition(cid), 72)
				setPlayerStorageValue(cid, item_uid.storage, 1)
			else
				doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You already found this talent point.")
				doSendMagicEffect(getThingPos(cid), 2)
			end
		end
	end
	return true
end
