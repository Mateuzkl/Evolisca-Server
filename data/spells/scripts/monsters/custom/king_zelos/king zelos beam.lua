local combat = createCombatObject()
setCombatParam(combat, COMBAT_PARAM_TYPE, COMBAT_FIREDAMAGE)
setCombatParam(combat, COMBAT_PARAM_EFFECT, CONST_ME_OLDMASVIS)

arr = {
    {1},
    {1},
    {1},
    {1},
    {3}
}

local area = createCombatArea(arr)
    setCombatArea(combat, area)

function onTargetTile(cid, pos)
    local creatureTable = {}
    local i = 1

        local v = getThingfromPos({x=pos.x, y=pos.y, z=pos.z, stackpos=i}).uid
        while v ~= 0 do
            if isCreature(v) == true then
                table.insert(creatureTable, v)
                if n == #creatureTable then
                    break
                end
            end
            i = i + 1
            v = getThingfromPos({x=pos.x, y=pos.y, z=pos.z, stackpos=i}).uid
        end
    if #creatureTable ~= nil and #creatureTable > 0 then
        for r = 1, #creatureTable do
            if creatureTable[r] ~= cid then
                local damage = (getCreatureMaxHealth((creatureTable[r])) * 60) / 100
                if isPlayer(creatureTable[r]) == true then
                    doTargetCombatHealth(cid, creatureTable[r], COMBAT_DROWNDAMAGE, -damage, -damage, CONST_ME_NONE)
                end
            end
        end
    end
    return true
end
        
setCombatCallback(combat, CALLBACK_PARAM_TARGETTILE, "onTargetTile")

function onCastSpell(cid, var)
    return doCombat(cid, combat, var)
end
