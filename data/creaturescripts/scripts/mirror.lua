dofile('data/lib/mirror_system.lua')
function onDeath(cid, corpse)
    -- Call the mirror challenge cleanup
    onMirrorDeath(cid)
    return true
end