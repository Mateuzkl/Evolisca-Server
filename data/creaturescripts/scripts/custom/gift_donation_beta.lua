function onLogin(cid)
    local premiumPoints = getPlayerPoints(cid)
if premiumPoints >= 1 and getAccountStorageValue(getPlayerAccountId(cid), 670666) <= 0 then
    if getPlayerVocation(cid) == 1 then
        doPlayerAddItem(cid, 42422, 1) -- dungeon exp potion
        doPlayerAddItem(cid, 7958, 1)
    elseif getPlayerVocation(cid) == 2 then
        doPlayerAddItem(cid, 42422, 1) -- dungeon exp potion
        doPlayerAddItem(cid, 7958, 1)
    elseif getPlayerVocation(cid) == 3 then
        doPlayerAddItem(cid, 42422, 1) -- dungeon exp potion
        doPlayerAddItem(cid, 8858, 1)
    elseif getPlayerVocation(cid) == 4 then
        doPlayerAddItem(cid, 42422, 1) -- dungeon exp potion
        doPlayerAddItem(cid, 2390, 1)
    end
    setAccountStorageValue(getPlayerAccountId(cid), 670666, 1)
else
  setAccountStorageValue(getPlayerAccountId(cid), 670666, 1)  
end

    return true
end