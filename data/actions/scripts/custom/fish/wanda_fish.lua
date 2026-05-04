local rege_condition = createConditionObject(CONDITION_REGENERATION)
setConditionParam(rege_condition, CONDITION_PARAM_DELAYED, 1)
setConditionParam(rege_condition, CONDITION_PARAM_TICKS, 60 * 60 * 1000)
setConditionParam(rege_condition, CONDITION_PARAM_MANAGAIN, 1000)
setConditionParam(rege_condition, CONDITION_PARAM_MANATICKS, 1000)
setConditionParam(rege_condition, CONDITION_PARAM_HEALTHGAIN, 1000)
setConditionParam(rege_condition, CONDITION_PARAM_HEALTHTICKS, 1000)
setConditionParam(rege_condition, CONDITION_PARAM_SUBID, 533)
setConditionParam(rege_condition, CONDITION_PARAM_BUFF, true)


function onUse(cid, item, fromPosition, itemEx, toPosition)
local PlayerLevel = getPlayerLevel(cid)
if(exhaustion.check(cid, 44771)) then
		doPlayerSendCancel(cid, "special fish eating cooldown: "..exhaustion.get(cid, 44771).."")
		return doSendMagicEffect(thingPos(cid), CONST_ME_POFF)
	end
            
if(PlayerLevel < 600) then
        doPlayerSendTextMessage(cid, 19, "Level 600 minimum.")
              doSendMagicEffect(thingPos(cid), CONST_ME_POFF)
        return false
	end
  if not (getCreatureCondition(cid, CONDITION_ATTRIBUTES, 533)) then
    doAddCondition(cid, rege_condition)
  end
        doSendAnimatedText(thingPos(cid), "POWER", COLOR_LIGHTBLUE)
        doPlayerSetStorageValue(cid, PlayerStorageKeys.increase_damage_fish, math.floor(os.time() + 3600))
        doPlayerSetStorageValue(cid, PlayerStorageKeys.reduction_damage_fish, math.floor(os.time() + 3600))
        doPlayerSetStorageValue(cid, PlayerStorageKeys.attack_speed_fish, math.floor(os.time() + 3600))

	exhaustion.set(cid, 44771, 1800)
	doSendMagicEffect(thingPos(cid), CONST_ME_BLUEMAGIC)
             
        doRemoveItem(item.uid, 1)
return true 
end