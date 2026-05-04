local combat = {
    [NORTH] = createCombatObject(),
    [EAST]  = createCombatObject(),
    [SOUTH] = createCombatObject(),
    [WEST]  = createCombatObject()
}

-- Set common combat parameters
for _, c in pairs(combat) do
    setCombatParam(c, COMBAT_PARAM_TYPE, COMBAT_FIREDAMAGE)
    setCombatParam(c, COMBAT_PARAM_EFFECT, CONST_ME_FIREAREA)
    setCombatParam(c, COMBAT_PARAM_DISTANCEEFFECT, CONST_ANI_FIRE)
end

-- Base attack area (SOUTH orientation)
local AREA_NECRO_WAVE = {
    {1, 1, 1, 1, 1},
    {0, 1, 1, 1, 0},
    {0, 0, 1, 0, 0},
    {0, 0, 1, 0, 0},
    {0, 0, 3, 0, 0},
    {0, 1, 0, 1, 0}
}

-- Function to rotate the area correctly
local function rotateArea(area, direction)
    local rotated = {}
    local rows, cols = #area, #area[1]

    if direction == WEST then  -- FIXED WEST
        for x = 1, cols do
            rotated[x] = {}
            for y = 1, rows do
                rotated[x][y] = area[rows - y + 1][x]
            end
        end
    elseif direction == NORTH then  -- NORTH (180° Rotation)
        for x = 1, rows do
            rotated[x] = {}
            for y = 1, cols do
                rotated[x][y] = area[rows - x + 1][cols - y + 1]
            end
        end
    elseif direction == EAST then  -- FIXED EAST
        for x = 1, cols do
            rotated[x] = {}
            for y = 1, rows do
                rotated[x][y] = area[y][cols - x + 1]
            end
        end
    else
        return area  -- SOUTH (original)
    end

    return rotated
end

-- Generate areas for different directions
local AREA_SOUTH = createCombatArea(AREA_NECRO_WAVE)
local AREA_WEST  = createCombatArea(rotateArea(AREA_NECRO_WAVE, WEST))
local AREA_NORTH = createCombatArea(rotateArea(AREA_NECRO_WAVE, NORTH))
local AREA_EAST  = createCombatArea(rotateArea(AREA_NECRO_WAVE, EAST))

setCombatArea(combat[SOUTH], AREA_SOUTH)
setCombatArea(combat[WEST], AREA_WEST)
setCombatArea(combat[NORTH], AREA_NORTH)
setCombatArea(combat[EAST], AREA_EAST)

-- ✅ Use `setCombatFormula` instead of `setCombatCallback`
local formulaBase = 5
local formulaMultiplier = 5
local formulaOffset = 7

for _, c in pairs(combat) do
    setAttackFormula(c, COMBAT_FORMULA_LEVELMAGIC, formulaBase, formulaMultiplier, formulaOffset, 7.5) -- ✅ FIXED
end

-- Cast spell based on player direction
function onCastSpell(cid, var)
    local direction = getCreatureLookDirection(cid)
    return doCombat(cid, combat[direction], var)
end
