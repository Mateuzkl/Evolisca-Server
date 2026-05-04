local config = {
	[13508] = { -- dung mount
		msg = "You have unlocked Tiger Slug mount.",
		cancel_msg = "You already have Tiger Slug mount.",
		mount_id = 14
	},
	[18447] = { -- dung mount
		msg = "You have unlocked Ironblight mount.",
		cancel_msg = "You already have Ironblight mount.",
		mount_id = 29
	},
	[18448] = { -- dung mount
		msg = "You have unlocked Magma Crawler mount.",
		cancel_msg = "You already have Magma Crawler mount.",
		mount_id = 30
	},
	[21452] = { --crused chest mount
		msg = "You have unlocked Hellgrip mount.",
		cancel_msg = "You already have Hellgrip mount.",
		mount_id = 39
	},
	[22726] = { --ursagrodon mount -- boss loot
		msg = "You have unlocked Ursagrodon mount.",
		cancel_msg = "You already have Ursagrodon mount.",
		mount_id = 38
	},
	[41310] = { --Dawn Strayer mount
		msg = "You have unlocked Dawn Strayer mount.",
		cancel_msg = "You already have Dawn Strayer mount.",
		mount_id = 166
	},
	[41286] = { --Gold Sphinx --- dungeon npc
		msg = "You have unlocked Gold Sphinx mount.",
		cancel_msg = "You already have Gold Sphinx mount.",
		mount_id = 107
	},
	[27605] = { --Shadow Draptor --- online point npc 
		msg = "You have unlocked Shadow Draptor mount.",
		cancel_msg = "You already have Shadow Draptor mount.",
		mount_id = 24
	},
	[43468] = { --Ink Spotted Koi --- frozen dung 
		msg = "You have unlocked Ink Spotted Koi mount.",
		cancel_msg = "You already have Ink Spotted Koi mount.",
		mount_id = 195
	},
	[43466] = { --Ringtail Waccoon --- random box
		msg = "You have unlocked Ringtail Waccoon mount.",
		cancel_msg = "You already have Ringtail Waccoon mount.",
		mount_id = 68
	},
	[43691] = { --Mouldpincer --- raid bosses
		msg = "You have unlocked Mouldpincer mount.",
		cancel_msg = "You already have Mouldpincer mount.",
		mount_id = 91
	},
	[13247] = { --Rapid Boar --- apes dung 
		msg = "You have unlocked Rapid Boar mount.",
		cancel_msg = "You already have Rapid Boar mount.",
		mount_id = 10
	},
	[45522] = { --Scorpion King Mount --- craft
		msg = "You have unlocked Scorpion King Mount.",
		cancel_msg = "You already have Scorpion King Mount.",
		mount_id = 21
	},
	[45523] = { --Crimson Ray Mount --- craft
		msg = "You have unlocked Crimson Ray Mount.",
		cancel_msg = "You already have Crimson Ray Mount.",
		mount_id = 33
	},
	[45524] = { --Blackpelt Mount --- craft
		msg = "You have unlocked Blackpelt Mount.",
		cancel_msg = "You already have Blackpelt Mount.",
		mount_id = 58
	},
	[45521] = { --Steel Bee Mount --- craft
		msg = "You have unlocked Steel Bee Mount.",
		cancel_msg = "You already have Steel Bee Mount.",
		mount_id = 60
	},
	[45706] = { --Darkfire Devourer --- craft
		msg = "You have unlocked Darkfire Devourer.",
		cancel_msg = "You already have Darkfire Devourer.",
		mount_id = 192
	},
	[45757] = { --Darkfire Devourer --- craft
		msg = "You have unlocked Bogwurm Mount.",
		cancel_msg = "You already have Bogwurm Mount.",
		mount_id = 198
	},
	[10136] = { --Darkfire Devourer --- craft
		msg = "You have unlocked Singeing Steed Mount.",
		cancel_msg = "You already have Singeing Steed Mount.",
		mount_id = 190
	},
	[32014] = { --Darkfire Devourer --- craft
		msg = "You have unlocked Prismatic unicorn Mount.",
		cancel_msg = "You already have Prismatic unicorn Mount.",
		mount_id = 115
	},
	[42174] = { --Darkfire Devourer --- craft
		msg = "You have unlocked Ebony Tiger Mount.",
		cancel_msg = "You already have Ebony Tiger Mount.",
		mount_id = 123
	},
	[41100] = { --Darkfire Devourer --- craft
		msg = "You have unlocked Woodland Prince Mount.",
		cancel_msg = "You already have Woodland Prince Mount.",
		mount_id = 54
	},
	[46201] = {
		msg = "You have unlocked Antelope Mount.",
		cancel_msg = "You already have Antelope Mount.",
		mount_id = 163
	},
	[46225] = {
		msg = "You have unlocked Emerald Raven Mount.",
		cancel_msg = "You already have Emerald Raven Mount.",
		mount_id = 182
	}
}


function onUse(cid, item, frompos, item2, topos)
	if isPlayer(cid) then
		local item_id = config[item.id]
		if(not canPlayerRideMount(cid, item_id.mount_id)) then
			doPlayerAddMount(cid, item_id.mount_id)
			doRemoveItem(item.uid, 1)
			doSendMagicEffect(getPlayerPosition(cid), 28)
			doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, item_id.msg)
			addAttributePoint(cid)
			doGratz(cid)
		else
			doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, item_id.cancel_msg)
			doSendMagicEffect(getPlayerPosition(cid), 2)
		end
	end
	return true
end
