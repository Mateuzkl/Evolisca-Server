local bosses = {
  {name = "Emberflare", storage = GlobalStorageKeys.boss_raid_parchment},
  {name = "Orshabaal", storage = GlobalStorageKeys.boss_raid_parchment},
	{name = "Ferumbras", storage = GlobalStorageKeys.boss_raid_parchment},
	{name = "Dreadflame", storage = GlobalStorageKeys.boss_raid_parchment},
  {name = "Bazir", storage = GlobalStorageKeys.boss_raid_parchment}
}

local endRaidBossEvent = 0
function onKill(cid, target, damage)
	if(not isPlayer(cid))then
		return true
	end
local name = string.lower(getCreatureName(target))	
	for _, boss in ipairs(bosses) do
	if(string.lower(boss.name) == name) then
		doSetStorage(boss.storage, 0)
		stopEvent(endRaidBossEvent)
	end
end
	return true
end
