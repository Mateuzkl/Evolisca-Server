local config = {
  [2498] = {
    price = 40000,
    price_for_donation = 50
  },
  [2475] = {
    price = 6000,
    price_for_donation = 50
  },
  [2497] = {
    price = 9000,
    price_for_donation = 50
  },
  [2491] = {
    price = 5000,
    price_for_donation = 50
  },
  [2462] = {
    price = 4000,
    price_for_donation = 50
  },
  [2663] = {
    price = 500,
    price_for_donation = 50
  },
  [2458] = {
    price = 35,
    price_for_donation = 50
  },
  [2459] = {
    price = 30,
    price_for_donation = 50
  },
  [2645] = {
    price = 40000,
    price_for_donation = 50
  },
  [2195] = {
    price = 40000,
    price_for_donation = 50
  },
  [2646] = {
    price = 100000,
    price_for_donation = 50
  },
  [2492] = {
    price = 60000,
    price_for_donation = 50
  },
  [2494] = {
    price = 90000,
    price_for_donation = 50
  },
  [2466] = {
    price = 30000,
    price_for_donation = 50
  },
  [2487] = {
    price = 20000,
    price_for_donation = 50
  },
  [2476] = {
    price = 5000,
    price_for_donation = 50
  },
  [2656] = {
    price = 15000,
    price_for_donation = 50
  },
  [2463] = {
    price = 400,
    price_for_donation = 50
  },
  [2465] = {
    price = 200,
    price_for_donation = 50
  },
  [2464] = {
    price = 100,
    price_for_donation = 50
  },
  [2470] = {
    price = 80000,
    price_for_donation = 50
  },
  [2488] = {
    price = 15000,
    price_for_donation = 50
  },
  [2477] = {
    price = 6000,
    price_for_donation = 50
  },
  [2647] = {
    price = 500,
    price_for_donation = 50
  },
  [2478] = {
    price = 100,
    price_for_donation = 50
  },
  [2514] = {
    price = 80000,
    price_for_donation = 50
  },
  [2520] = {
    price = 40000,
    price_for_donation = 50
  },
  [2522] = {
    price = 100000,
    price_for_donation = 50
  },
  [2534] = {
    price = 25000,
    price_for_donation = 50
  },
  [2536] = {
    price = 8000,
    price_for_donation = 50
  },
  [2519] = {
    price = 5000,
    price_for_donation = 50
  },
  [2528] = {
    price = 4000,
    price_for_donation = 50
  },
  [2515] = {
    price = 200,
    price_for_donation = 50
  },
  [2518] = {
    price = 1500,
    price_for_donation = 50
  },
  [2525] = {
    price = 100,
    price_for_donation = 50
  },
  [2390] = {
    price = 150000,
    price_for_donation = 50
  },
  [2400] = {
    price = 90000,
    price_for_donation = 50
  },
  [2393] = {
    price = 10000,
    price_for_donation = 50
  },
  [2407] = {
    price = 6000,
    price_for_donation = 50
  },
  [2396] = {
    price = 4000,
    price_for_donation = 50
  },
  [2392] = {
    price = 3000,
    price_for_donation = 50
  },
  [2409] = {
    price = 1500,
    price_for_donation = 50
  },
  [2383] = {
    price = 800,
    price_for_donation = 50
  },
  [2377] = {
    price = 400,
    price_for_donation = 50
  },
  [2413] = {
    price = 70,
    price_for_donation = 50
  },
  [2406] = {
    price = 30,
    price_for_donation = 50
  },
  [2376] = {
    price = 25,
    price_for_donation = 50
  },
  [2414] = {
    price = 10000,
    price_for_donation = 50
  },
  [2431] = {
    price = 90000,
    price_for_donation = 50
  },
  [2427] = {
    price = 7500,
    price_for_donation = 50
  },
  [2432] = {
    price = 10000,
    price_for_donation = 50
  },
  [2430] = {
    price = 2000,
    price_for_donation = 50
  },
  [2387] = {
    price = 200,
    price_for_donation = 50
  },
  [2381] = {
    price = 200,
    price_for_donation = 50
  },
  [2378] = {
    price = 100,
    price_for_donation = 50
  },
  [2388] = {
    price = 20,
    price_for_donation = 50
  },
  [2391] = {
    price = 6000,
    price_for_donation = 50
  },
  [2421] = {
    price = 90000,
    price_for_donation = 50
  },
  [2436] = {
    price = 5000,
    price_for_donation = 50
  },
  [2434] = {
    price = 2000,
    price_for_donation = 50
  },
  [2423] = {
    price = 200,
    price_for_donation = 50
  },
  [2417] = {
    price = 60,
    price_for_donation = 50
  },
  [7402] = {
    price = 15000,
    price_for_donation = 50
  },
  [2123] = {
    price = 30000,
    price_for_donation = 50
  },
  [8873] = {
    price = 3000,
    price_for_donation = 50
  },
  [2398] = {
    price = 30,
    price_for_donation = 50
  },
  [10518] = {
    price = 100000,
    price_for_donation = 50
  }

}

function onUse(cid, item, frompos, item2, topos)
  if isPlayer(cid) then
    local spark1 = getTileItemById(topos, 8046)
    local spark2 = getTileItemById(topos, 8047)
    if topos and spark1 and spark2 then
      if (spark1.uid) > 0 or (spark2.uid) > 0 then
        return true
      end
    end

    local item2_id = config[item2.id]
    if item2_id then
      local size = getContainerSize(item2.uid)
      for i = 1, size do
      local item_inside = getContainerItem(item2.uid, size - i)
        if(item_inside ~= nil) then
          doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "eeeeeee.")
          return true
      end
    end
      local price = item2_id.price
      local donation_price = math.floor(price +(price*item2_id.price_for_donation)/100)
      if item.itemid == 22607 then
        doPlayerAddMoney(cid, donation_price)
        doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Sold 1x "..getItemNameById(item2.id).." for "..donation_price.." gold.")
      else
        doPlayerAddMoney(cid, price)
        doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Sold 1x "..getItemNameById(item2.id).." for "..price.." gold.")
      end
      doRemoveItem(item2.uid, 1)
      
    else
      doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You can't sell this item with the key.")
      doSendMagicEffect(getPlayerPosition(cid), 2)
    end
  end
  return true
end
