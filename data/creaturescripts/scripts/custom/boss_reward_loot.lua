local config = {
    ["Hero"] = {
        loot = {{2663,4,1},{2656,4,1},{7730,4,1},{2202,4,1},{2640,4,1},{8849,4,1},{8926,4,1},{7407,4,1},{7450,4,1},{8911,4,1},{2534,4,1},{2157,50,50},{2157,25,100}},
        message = "Congratulation For Defeating Poseidon,Your Reward is now in bag",
        effect = CONST_ME_SOUND_PURPLE,
        animatedText = {COLOR_BLUE,"YA!"},
        SendToDepot = true,
        BagId = 9775
    },
    ["Hypnos"] = {
        loot = {{2493,4,1},{2494,4,1},{2495,4,1},{2214,4,1},{5462,4,1},{8850,4,1},{8925,4,1},{7382,4,1},{2436,4,1},{8921,4,1},{6391,4,1},{2157,50,75},{2157,50,50},{2157,25,100}},
        message = "Congratulation For Defeating Hypnos,Your Reward is now in bag",
        effect = CONST_ME_SOUND_YELLOW,
        animatedText = {COLOR_MAYABLUE,"YA!"},
        SendToDepot = false,
        BagId = 2000
    }
}


function onKill(cid, target, damage, flags,war)
    if isPlayer(cid) and isMonster(target) then
        local monster = config[getCreatureName(target)]
        if monster then
            local bag = doCreateItemEx(monster.BagId, 1)
            for i = 1,#monster.loot do
                if monster.loot[i][2] >= math.random(1,100) then -- random chance to get the item
                    local item = doAddContainerItem(bag, monster.loot[i][1],monster.loot[i][3])
                end
            end
           
            if(getContainerItem(bag, 0).uid > 0)then -- check if the container has items or not
                doSendMagicEffect(getThingPos(cid), monster.effect)
                doSendAnimatedText(getThingPos(cid), monster.animatedText[2],monster.animatedText[1])
                if monster.SendToDepot then
                    doPlayerSendMailByName(getCreatureName(cid), bag, 2) -- send to depot
                else
                    doPlayerAddItemEx(cid, bag,true) -- send to bag
                end
                doPlayerSendTextMessage(cid, 25, monster.message)
            else
                doPlayerSendTextMessage(cid, 25, "Better Luck Next Time,You Got No Reward.")
            end
        end
    end
    return true
end