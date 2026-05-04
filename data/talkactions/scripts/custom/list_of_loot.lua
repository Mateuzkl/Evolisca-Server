
function onSay(cid, words, param, channel)
	local books = {
	["1"] = {"this loot in monster from 8-200..\n1: ".. getItemNameById(2497) .. " = 11000 gold coins.\n2: ".. getItemNameById(2656) .." = 15000 gold coins.\n3: " .. getItemNameById(7895) .." = 12000 gold coins.\n4: ".. getItemNameById(2476) .." = 10000 gold coins.\n5: ".. getItemNameById(2477) .." = 11000 gold coins.\n6: ".. getItemNameById(2534) .." = 10000 gold coins.\n7: ".. getItemNameById(2529) .." = 12000 gold coins."},
	["2"] = {"this loot in monster from 200-600..\n1: ".. getItemNameById(2498) .. "\n2: ".. getItemNameById(2466) .."\n3: " .. getItemNameById(2470) .."\n4: ".. getItemNameById(2195) .."\n5: ".. getItemNameById(2492) .."\n6: ".. getItemNameById(3968) .."\n7: ".. getItemNameById(2516) .."\n8: ".. getItemNameById(2536) .. "\n9: ".. getItemNameById(2491) .."\n10: " .. getItemNameById(2487) .."\n11: ".. getItemNameById(2488) .."\n12: ".. getItemNameById(2519) .."\n13: ".. getItemNameById(7903) .."\n14: ".. getItemNameById(7884) .."\n15: ".. getItemNameById(7885) .."\n16: ".. getItemNameById(7886) ..""},
	["3"] = {"this loot in monster from 600-1200..\n1: ".. getItemNameById(11302) .. "\n2: ".. getItemNameById(11356) .."\n3: " .. getItemNameById(11303) .."\n4: ".. getItemNameById(11117) .."\n5: ".. getItemNameById(11301) .."\n6: ".. getItemNameById(11304) .."\n7: ".. getItemNameById(9931) .."\n8: ".. getItemNameById(2645) .. "\n9: ".. getItemNameById(8891) .."\n10: " .. getItemNameById(12607) .."\n11: ".. getItemNameById(5741) .."\n12: ".. getItemNameById(8880) .."\n13: ".. getItemNameById(11240) .."\n14: ".. getItemNameById(2522) .."\n15: ".. getItemNameById(2520) .."\n16: ".. getItemNameById(8887) .."\n17: ".. getItemNameById(8889) ..""}
}
	local book = books[param]
	if(not book) then
		return false
	end
	local text = book[1]
	doShowTextDialog(cid, 8900, text)
return true
end
