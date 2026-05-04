loot_array = {
[2497] = 11000,[2656] = 15000,[7895] = 12000,[2476] = 10000,[2477] = 11000,[2534] = 10000,[2529] = 12000,
[2498] = 30000,[2466] = 25000,[2470] = 30000,[2195] = 30000,[2492] = 30000,[3968] = 30000,[2516] = 15000,[2536] = 20000,[2491] = 18000,[2487] = 25000,[2488] = 22000,[2519] = 22000,[7903] = 17000,[7884] = 20000,[7885] = 20000,[7886] = 14000,
[11302] = 35000,[11356] = 35000,[11303] = 27000,[11117] = 40000,[11301] = 35000,[11304] = 35000,[9931] = 40000,[2645] = 35000,[8891] = 33000,[12607] = 50000,[5741] = 40000,[8880] = 45000,[2522] = 50000,[2520] = 35000,[8887] = 42000,[8889] = 55000,
[8888] = 95000,[2500] = 65000,[2472] = 75000,[8885] = 90000,[8884] = 65000,[3983] = 70000,[2495] = 60000,[2469] = 70000,[7894] = 70000,[5462] = 80000,[2644] = 60000,[11118] = 80000,[11240] = 80000,[2537] = 70000,[2514] = 60000,[2499] = 60000}

loot_token = {
[2663] = 1,[13756] = 4,[25413] = 8,[8821] = 1,[2503] = 2,[8865] = 3,[37463] = 5,[15407] = 7,[2504] = 1,[7730] = 1,[15490] = 3,
[40351] = 10,[9932] = 1,[2646] = 3,[40949] = 7,[2523] = 1,[6391] = 3,[6433] = 7,[40964] = 3,[10309] = 4,[12424] = 5,[12667] = 6,
[7383] = 1,[7437] = 1,[7456] = 1,[6528] = 4,[9955] = 8,[7435] = 4,[7427] = 4,[18465] = 6,[8924] = 6,[7414] = 6,[13880] = 1,[18390] = 4,[7429] = 6,[8849] = 1,[7410] = 6,[8926] = 6,[8851] = 4,[25523] = 6,[2131] = 6,[18453] = 6,
[40860] = 7,[40852] = 7,[40951] = 7,[40851] = 7,[40860] = 10,[40852] = 10,[40951] = 10,[40851] = 10,[12647] = 10,[11144] = 7,[13559] = 7,[41276] = 7,[33276] = 7,[26343] = 7,[41305] = 7,[27730] = 7,[41022] = 10,[26342] = 10,[12647] = 7,
[25391] = 10,[36282] = 10,[2361] = 10,[25926] = 10,[25934] = 10,[25942] = 10,[30691] = 10,[30692] = 10,[40963] = 10,[41063] = 10,[40851] = 10}

--total[1] - items sold
--total[2] - price
--total[3] - sent back

function doSellItemToken(item, cid, position, show, scepter)
    if(not item or (not isPlayer(cid)) or (not position)) then
        return false
    end

    local item_token = loot_token[item.itemid]
     if(scepter) then
     if(item_token and item_token > 0) then
        local count = item.type
        if(count > 1) then
            item_token = item_token * count
        end


        doRemoveItem(item.uid)
        if(show) then
            doPlayerAddItem(cid, 40407, item_token)
            doSendMagicEffect(position, CONST_ME_MAGIC_BLUE)
            if(count > 1) then
                doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_ORANGE, "You have sold "..count.."x "..getItemNameById(item.itemid)..""..(count > 1 and "s" or "").." for "..item_token.." star coins.")
            else
                doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_ORANGE, "You have sold the "..getItemNameById(item.itemid).." for "..item_token.." star coins.")
            end
            doSendAnimatedText(position, "+"..item_token.." Coins", COLOR_DARKYELLOW)
            
            local value = getCreatureStorage(cid, 'lootTip')
            if(value == -1) then
                doCreatureSetStorage(cid, 'lootTip', 1)
                doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR,  "Tip: You can use bank system by commands: !balance, !withdraw and !deposit.")
            end
            return true
        else
            return item_token
        end
    end
    end

    return false
end

function doSellItem(item, cid, position, show, scepter)
    if(not item or (not isPlayer(cid)) or (not position)) then
        return false
    end

    local item_price = loot_array[item.itemid]
    if(item_price and item_price > 0) then
        local count = item.type
        if(count > 1) then
            item_price = item_price * count
        end

        if(scepter and isGoldenAccount(cid)) then
            item_price = math.floor(item_price * 1.2)
        end
        if (scepter and not isGoldenAccount(cid)) then
              item_price = math.floor(item_price * 1.1)
        end

        --check for upgrades

        doRemoveItem(item.uid)
        if(show) then
            doPlayerSetBalance(cid, getPlayerBalance(cid) + item_price)
            doSendMagicEffect(position, CONST_ME_MAGIC_BLUE)
            if(count > 1) then
                doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_ORANGE, "You have sold "..count.."x "..getItemNameById(item.itemid)..""..(count > 1 and "s" or "").." for "..item_price.." gold coins, the money Transferred to the bank.")
            else
                doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_ORANGE, "You have sold the "..getItemNameById(item.itemid).." for "..item_price.." gold coins, the money Transferred to the bank.")
            end
            doSendAnimatedText(position, "+"..item_price.."", COLOR_DARKYELLOW)
            
            local value = getCreatureStorage(cid, 'lootTip')
            if(value == -1) then
                doCreatureSetStorage(cid, 'lootTip', 1)
                doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR,  "Tip: You can use bank system by commands: !balance, !withdraw and !deposit.")
            end
            return true
        else
            return item_price
        end
    end

    return false
end

function doSellContainer(item, cid, position, finish, scepter)
    if(not item or not isPlayer(cid) or not position) then
        return false
    end
    local total_amount = 0
    local total_sold = 0
    local total_notsold = 0
    local size = getContainerSize(item.uid)
    for i = 1, size do
        local item_inside = getContainerItem(item.uid, size - i)
        if(item_inside ~= nil) then
            if(isContainer(item_inside.uid)) then
                local tmp, tmp_sold, tmp_nonsellable = doSellContainer(item_inside, cid, position, false, scepter)
                if(tmp_sold > 0) then
                    total_amount = total_amount + tmp
                    total_sold = total_sold + tmp_sold
                    total_notsold = total_notsold + tmp_nonsellable
                else
                    total_notsold = total_notsold + tmp_nonsellable
                end

                total_notsold = total_notsold + 1
            else
                local tmp = doSellItem(item_inside, cid, position, false, scepter)
                if(not tmp) then
                    total_notsold = total_notsold + 1
                else
                    total_amount = total_amount + tmp
                    total_sold = total_sold + 1
                end             
            end
        end
    end

    if(finish) then
        if(total_notsold > 0 and total_sold > 0 and total_amount > 0) then
            doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_ORANGE, "You have sold "..total_sold.." item"..(total_sold > 1 and "s" or "").." for "..total_amount.." gold coins, the money Transferred to the bank.. "..total_notsold.." items are not sellable.")
        elseif(total_sold > 0 and total_amount > 0) then
            doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_ORANGE, "You have sold "..total_sold.." item"..(total_sold > 1 and "s" or "").." for "..total_amount.." gold coins, the money Transferred to the bank.")
        else
            doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_ORANGE, "There are no sellable items.")
        end
        if(total_amount > 0) then
            doPlayerSetBalance(cid, getPlayerBalance(cid) + total_amount)
        end
        doSendMagicEffect(position, CONST_ME_MAGIC_BLUE)
    else
        return total_amount, total_sold, total_notsold
    end
    
    return true
end


function doSellContainerKey(item, cid, position, finish, scepter)
    if (not item or not isPlayer(cid) or not position) then
        return false
    end

    local total_amount = 0
    local total_sold = 0
    local total_notsold = 0
    local size = getContainerSize(item.uid)

    for i = 1, size do
        local item_inside = getContainerItem(item.uid, size - i)
        if (item_inside ~= nil) then
            if (isContainer(item_inside.uid)) then
                local tmp, tmp_sold, tmp_nonsellable = doSellContainer(item_inside, cid, position, false, scepter)
                if (tmp_sold > 0) then
                    total_amount = total_amount + tmp
                    total_sold = total_sold + tmp_sold
                    total_notsold = total_notsold + tmp_nonsellable
                else
                    total_notsold = total_notsold + tmp_nonsellable
                end

                total_notsold = total_notsold + 1
            else
                local tmp = doSellItem(item_inside, cid, position, false, scepter)
                if (not tmp) then
                    total_notsold = total_notsold + 1
                else
                    total_amount = total_amount + tmp
                    total_sold = total_sold + 1
                end
            end
        end
    end

    if (finish) then
        if (total_notsold > 0 and total_sold > 0 and total_amount > 0) then
            doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_ORANGE, "You have sold " .. total_sold .. " item" .. (total_sold > 1 and "s" or "") .. " for " .. total_amount .. " gold coins. The money has been transferred to the bank. " .. total_notsold .. " items are not sellable.")
        elseif (total_sold > 0 and total_amount > 0) then
            doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_ORANGE, "You have sold " .. total_sold .. " item" .. (total_sold > 1 and "s" or "") .. " for " .. total_amount .. " gold coins. The money has been transferred to the bank.")
        else
            doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_ORANGE, "There are no sellable items.")
        end

        if (total_amount > 0) then
            doPlayerSetBalance(cid, getPlayerBalance(cid) + total_amount)
        end
        doSendMagicEffect(position, CONST_ME_MAGIC_BLUE)
    end

    return total_sold > 0 -- Return true if items were sold, false otherwise
end
