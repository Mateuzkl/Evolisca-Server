function onExtendedOpcode(cid, opcode, buffer)

 if opcode == 7 then
       local json_status, json_data =
    pcall(
    function()
      return json.decode(buffer)
    end
  )
  if not json_status then
    print("SHOP json error: " .. json_data)
    return false
  end

  local action = json_data["action"]
  local data = json_data["data"]
  if not action or not data then
    return false
  end

  local bosses = { -- tasks bosses not add here 
 ["Infectanus"] = 120000,
 ["Ward Barbarian"] = 200000,
 ["Ethershreck"] = 300000,
 ["Ancient Fungus"] = 5000000,
 ["Lizard High Guard"] = 5000000,
 ["Dracola"] = 350000,
 ["Actors Power"]= 3500000,
 ["Glooth Bomb"]= 10000000,
 ["Bazir"]= 300000000,
 ["Dreadflame"]= 99000000,
 ["Emberflare"]= 55000000,
 ["Ferumbras"]= 80000000,
 ["Orshabaal"]= 70000000,
 ["Diblis the fair"]= 1500000,
 ["Serpent Pride"]= 800000,
 ["Blood Priest"]= 1200000,
 ["Giant Spider"]= 90000,
 ["Cerberus"]= 2500000,
 ["Abyssador"]= 10000000,
 ["Death Dragon"]= 800000,
 ["Evil Man"]= 1000000,
 ["Mortal Illusion"]= 18000000,
 ["Kerberos"]= 10000000,
 ["Shadowgeist"]= 8000000,
 ["Phantom Shade"]= 8000000,
 ["Eldritchbane"]= 10000000,
 ["Frostbite"]= 15000000,
 ["Ise"]= 22000000,
 ["Death Mage"]= 250000,
 ["Lord Heskel"]= 65000000,
 ["Blackbeard the Ruthless"]= 50000000,
 ["Omrafir"]= 99000000,
 ["Saga"]= 45000000,
 ["Tyrn"]= 40000000,
 ["Senkken"]= 35000000,
 ["Ashee"]= 100000000,
 ["Arachnid Queen"]= 99000000,
 ["Gaz'Haragoth"]= 130000000,
 ["Golden Champion"]= 99000000,
 ["Cinnamon Ibex"]= 15000000,
 ["Dwarf Geomancer"]= 8000000,
 ["Demon Visco"]= 85000000,
 ["Shenlong Lord"]= 100000000,
 ["Flamewrath"]= 400000000,
 ["Savage King"]= 7000000,
 ["Gorillion"]= 150000000,
 ["Arcanum"]= 180000000,
 ["Sorcelight"]= 180000000,
 ["Grimreaper"]= 250000000,
 ["Nyx"]= 100000000,
 ["Chillax"]= 250000000,
 ["Snowdrake"]= 450000000,
 ["Frostbite Leviathan"]= 900000000,
 ["Hunter of Zviath"]= 900000000,
 ["Gaze of The Abyss"]= 900000000,
 ["Skalon"]= 900000000,
 ["Jungle Core"]= 550000000,
 ["The Guru"]= 550000000,
 ["Xiarax"]= 550000000,
 ["Zorah"]= 550000000,
 ["Metal Freak"]= 10000000
}

if action == "barinfo" then
    doSendPlayerExtendedOpcode(cid,7, json.encode({action = "updateInfo", data = bosses}))
end
end
    return true
  end