dofile('data/lib/custom_cursed_chests.lua')
function onDeath(cid, corpse, deathList)
    return ChestSystem:onDeath(cid, corpse, deathList) 
end
