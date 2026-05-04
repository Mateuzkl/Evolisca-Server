local function executeFungusDamage(cid, position)
    if not isCreature(cid) then
        return false
    end
    
    if not isWalkable(position, false, true) then
        return false
    end
    
    doSendMagicEffect(position, 230)
    
    local target = getTopCreature(position).uid
    if isCreature(target) and canDoCombatLua(cid, target) then
        doTargetCombatHealth(cid, target, COMBAT_FIREDAMAGE, -60000, -75000, CONST_ME_FIREAREA)
    end
end

local function getX(x, counter, size)
    if counter == 0 then
        x = 0
    elseif counter <= size / 4 then
        x = x - 1
    elseif counter <= size - (size / 4) then
        x = x + 1
    else
        x = x - 1
    end
    
    return x
end

local function getY(y, counter, size)
    if counter == 0 then
        y = size / 4
    elseif counter <= (size / 4) * 2 then
        y = y - 1
    else
        y = y + 1
    end
    
    return y
end

function onCastSpell(cid, var, iconId, spellLevel, direction, effectId)
    local position = getThingPos(cid)
    for j = 0, 1 do
        for i = 2, 4 do
            local px, py
            local size = (i + 1) * 4
            for counter = 0, size - 1 do
                px = getX(px, counter, size)
                py = getY(py, counter, size)
                
                local delay = 0
                if counter < size / 2 then
                    delay = (j * 1000) + (i * 700) + (counter * 80)
                else
                    delay = (j * 1000) + (i * 700) + ((counter - (size / 2)) * 80)
                end
                
                addEvent(executeFungusDamage, delay, cid, {x = position.x + px, y = position.y + py, z = position.z}, 230)
            end
        end
    end
    
    return true
end