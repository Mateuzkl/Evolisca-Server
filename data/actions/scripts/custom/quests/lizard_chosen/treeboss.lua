local config = { 
[8314] = 8313,
position = {x=1126,y=1104,z=7},
 monster = "rat"
}
local frompos = {x=1128, y=1101, z=7}
local function Back(cid)
if math.random(1, 1) == 1 then
doTransformItem(getTileItemById(frompos,8313).uid, 8314)
end
return true
end		
local text = "You have upgraded mixed runes."
local disteffect = CONST_ANI_SUDDENDEATH
local effect = 66
function onUse(cid, item, fromPosition, itemEx, toPosition)
if config[itemEx.itemid] and itemEx.actionid == 6632 then
doTransformItem(itemEx.uid, config[itemEx.itemid])
doRemoveItem(item.uid, 1)
doCreateMonster(config.monster, config.position, false)
addEvent(Back,5000,cid)	
local position = getCreaturePosition(cid)
doSendMagicEffect(position, effect)
doCreatureSay(cid, "Upgraded!", TALKTYPE_ORANGE_1)
else
    doPlayerSendCancel(cid, "Ahhh.. Yous was very close to do that. try again but be fast...")
end
return true
end

