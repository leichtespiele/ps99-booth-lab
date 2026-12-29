-- ps99-booth-lab / run.lua
-- entry file: inline config + loadstring to the obfuscated main on GitHub.
-- paste this into Potassium directly, OR push it to GitHub and paste the
-- one-liner at the bottom instead.

-- >>> edit these if you rename/move the repo <<<
local GITHUB_OWNER  = "leichtespiele"
local GITHUB_REPO   = "ps99-booth-lab"
local GITHUB_BRANCH = "main"

local base = ("https://raw.githubusercontent.com/%s/%s/%s/"):format(
    GITHUB_OWNER, GITHUB_REPO, GITHUB_BRANCH)
if base:find("<you>", 1, true) or base:find("<repo>", 1, true) then
    error("[booth] edit GITHUB_OWNER / GITHUB_REPO at the top of run.lua first", 0)
end

------------------------------------------------------------------
-- inline config. main.obf.lua reads this via _G.__booth_config.
------------------------------------------------------------------
_G.__booth_config = {
    booth_slots = 6,
    currency    = "diamonds",

    hop = {
        enabled          = true,
        interval_minutes = 20,
        jitter_seconds   = 60,
        retry_seconds    = 60,
    },

    pets = {
        -- current event rotation (Christmas 2026)
        ["huge_candy_cane_cat"]  = { price = 50000 },
        ["huge_gift_cat"]        = { price = 30000, shiny = false },
        ["huge_snowman"]         = { price = 25000, golden_only = true },
        ["huge_festive_agony"]   = { price = 200000, rainbow_only = true, shiny = true },

        -- previous event rotation (Halloween 2026)
        ["huge_pumpkin_cat"]     = { price = 40000 },
        ["huge_ghost_agony"]     = { price = 60000, golden_only = true, shiny = true },
    },

    rate = {
        per_action         = 1.4,
        per_action_jitter  = 0.6,
        batch_size         = 3,
        batch_pause        = 6.0,
        batch_pause_jitter = 2.5,
        cycle              = 12.0,
        cycle_jitter       = 4.0,
    },
}

------------------------------------------------------------------
-- so the server-hop loop in main.obf.lua can requeue THIS file
-- (config + fetch) on the new server via queue_on_teleport.
------------------------------------------------------------------
_G.__booth_loader_src = ("loadstring(game:HttpGet(%q))()"):format(base .. "run.lua")

------------------------------------------------------------------
-- fetch and execute the obfuscated main
------------------------------------------------------------------
loadstring(game:HttpGet(base .. "dist/main.obf.lua"))()

--[[
    ONE-LINER (paste into Potassium console):
    loadstring(game:HttpGet("https://raw.githubusercontent.com/leichtespiele/ps99-booth-lab/main/run.lua"))()
]]
