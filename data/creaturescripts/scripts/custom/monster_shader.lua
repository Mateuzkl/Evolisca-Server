function onSpawn(cid)
	if(not isCreature(cid)) then
		return true
	end	

local white_skull ={lookType = getCreatureOutfit(cid).lookType, lookHead = getCreatureOutfit(cid).lookHead, lookAddons = getCreatureOutfit(cid).lookAddons, lookLegs = getCreatureOutfit(cid).lookLegs, lookBody = getCreatureOutfit(cid).lookBody, lookFeet = getCreatureOutfit(cid).lookFeet, mount = getCreatureOutfit(cid).lookMount, aura = getCreatureOutfit(cid).lookWings, wings = getCreatureOutfit(cid).lookAura, shader = 2} -- Team I OutFit
local green_skull ={lookType = getCreatureOutfit(cid).lookType, lookHead = getCreatureOutfit(cid).lookHead, lookAddons = getCreatureOutfit(cid).lookAddons, lookLegs = getCreatureOutfit(cid).lookLegs, lookBody = getCreatureOutfit(cid).lookBody, lookFeet = getCreatureOutfit(cid).lookFeet, mount = getCreatureOutfit(cid).lookMount, aura = getCreatureOutfit(cid).lookWings, wings = getCreatureOutfit(cid).lookAura, shader = 3} -- Team I OutFit
local red_skull ={lookType = getCreatureOutfit(cid).lookType, lookHead = getCreatureOutfit(cid).lookHead, lookAddons = getCreatureOutfit(cid).lookAddons, lookLegs = getCreatureOutfit(cid).lookLegs, lookBody = getCreatureOutfit(cid).lookBody, lookFeet = getCreatureOutfit(cid).lookFeet, mount = getCreatureOutfit(cid).lookMount, aura = getCreatureOutfit(cid).lookWings, wings = getCreatureOutfit(cid).lookAura, shader = 4} -- Team I OutFit
local black_skull ={lookType = getCreatureOutfit(cid).lookType, lookHead = getCreatureOutfit(cid).lookHead, lookAddons = getCreatureOutfit(cid).lookAddons, lookLegs = getCreatureOutfit(cid).lookLegs, lookBody = getCreatureOutfit(cid).lookBody, lookFeet = getCreatureOutfit(cid).lookFeet, mount = getCreatureOutfit(cid).lookMount, aura = getCreatureOutfit(cid).lookWings, wings = getCreatureOutfit(cid).lookAura, shader = 5} -- Team I OutFit
	local skull = getCreatureSkull(cid)
	if isMonster(cid) and skull == SKULL_WHITE then
	doCreatureChangeOutfit(cid, white_skull)
elseif isMonster(cid) and skull == SKULL_GREEN then
	doCreatureChangeOutfit(cid, green_skull)
elseif isMonster(cid) and skull == SKULL_RED then
	doCreatureChangeOutfit(cid, red_skull)
elseif isMonster(cid) and skull == SKULL_BLACK then
	doCreatureChangeOutfit(cid, black_skull)
end
	return true
end


--[[if ismonster(cid) then
if(skull == SKULL_WHITE && random_range(1,100) <= 5) //rare bosses got chance to drop ability stone
	{
		uint16_t itemID = 40840;
		if(skull == SKULL_GREEN && random_range(1,100) <= 10)
		{
			itemID = 9636;
		}
		else if(skull == SKULL_RED && random_range(1,100) <= 15)
		{
			itemID = 41044;
		}
		else if(skull == SKULL_BLACK && random_range(1,100) <= 20)
		{
			itemID = 40870;
		}
		
		if(Item* abStone = Item::CreateItem(itemID, 1))
		{
			//abStone->setGrade(grade);

			if(!fakeCorpse)
				corpse->__internalAddThing(abStone);
			else
			{
				if(!begin)
					descr << ", ";
				else
					begin = false;

				descr << abStone->getNameDescription();

				if(deathList.size() > 0)
				{
					Creature* creature = NULL;
					int32_t index = random_range(0, deathList.size()), cnt = 0;
					for(DeathList::iterator it = deathList.begin(); it != deathList.end(); ++it)
					{
						if(it->isNameKill())
							continue;

						if(creature == NULL || index == cnt)
						{
							if(it->getKillerCreature()->getPlayer())
								creature = it->getKillerCreature();
							else if(it->getKillerCreature()->getPlayerMaster())
								creature = it->getKillerCreature()->getMaster();

							cnt++;
						}
					}

					if(creature && creature->getPlayer())
					{
						g_game.internalPlayerAddItem(NULL, creature->getPlayer(), abStone);
						descr << " (" << creature->getName() << ")";
					}
					else
						g_game.internalAddItem(NULL, corpse->getTile(), abStone, INDEX_WHEREEVER, FLAG_NOLIMIT);
				}
				else
					g_game.internalAddItem(NULL, corpse->getTile(), abStone, INDEX_WHEREEVER, FLAG_NOLIMIT);				
			}
		}
	}]]--
	