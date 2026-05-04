local bosses = {
    {name = 'Demodras', storage = 350201},
    {name = 'The Old Widow', storage = 350202},
    {name = 'Elite Akrabuut', storage = 350203},
    {name = 'The Many', storage = 350204},
    {name = 'Elf Royal', storage = 350212},
    {name = 'Furyosa', storage = 350205},
    {name = 'Plagirath', storage = 350215},
    {name = 'paiz the pauperizer', storage = 350206},
    {name = 'Stonecracker', storage = 350207},
    {name = 'Heartless', storage = 350208},
    {name = 'Inferno Blob', storage = 350214},
    {name = 'Arachnogar', storage = 350209},
    {name = 'Venomclaw the Tyrant', storage = 350210},
    {name = 'Dreadlord Azazel', storage = 350211},
    {name = 'Devil Man', storage = 350213},
    {name = 'Meghanada', storage = 350216},
    {name = 'Primeval Chieftain', storage = 350217},
    {name = 'Alpha Ape', storage = 350218},
    {name = 'Mystiq', storage = 350219},
    {name = 'Blizzard', storage = 350220},
    {name = 'Kaltharion the Infinite', storage = 350221},
    {name = 'Glaciel', storage = 350222},
    {name = 'Quara Pincher Scout', storage = 350223},
    {name = 'The Evil Eye', storage = 350224},
    {name = 'Bloodback', storage = 350225},
    {name = 'War Horse', storage = 350226},
    {name = 'Silver Dragon', storage = 350227},
    {name = 'Daily Bosses', storage = 350228}
}

function onSay(cid, words, param, channel)
    if (exhaustion.get (cid, 99911)) then
        doPlayerSendCancel (cid, "You must wait "..exhaustion.get (cid, 99911).. " to use this command again!")
return true
end
exhaustion.set(cid, 99911, 5)
    if param == "" then
        doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "Usage: !boss boss name")
        return true
    end

    local search = param:lower()
    for i = 1, #bosses do
        local boss = bosses[i]
        if boss.name:lower():find(search) then
            local charges = getCreatureStorage(cid, boss.storage)
            if charges < 0 then charges = 0 end
            doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, boss.name .. " charges: " .. charges)
            return true
        end
    end

    doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_RED, "Boss not found. Please check the name.")
    return true
end
