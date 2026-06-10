-- name: [CS] Heyn
-- description: heyn

local TEXT_MOD_NAME = "[CS] Heyn"

if not _G.charSelectExists then
    djui_popup_create("\\#ffffdc\\\n"..TEXT_MOD_NAME.."\nRequires the Character Select Mod\nto use as a Library!\n\nPlease turn on the Character Select Mod\nand Restart the Room!", 6)
    return 0
end

local E_MODEL_HEYN = smlua_model_util_get_id("heyn_geo")
local ICON_HEYN= get_texture_info("heyn_icon")
local HEYN_GRAFFITI = get_texture_info("heyn_graffiti")

local PALETTE_HEYN = {
    [PANTS]  = "3C5160",
    [SHIRT]  = "394649",
    [GLOVES] = "FFFFFF",
    [SHOES]  = "384649",
    [HAIR]   = "2D4E7E",
    [SKIN]   = "FFF1DB",
    [CAP]    = "9EA09F",
	[EMBLEM] = "B24C46"
}

--anims = {
--    [charSelect.CS_ANIM_MENU] = 'CHAR_MENU_ANIM'
--}

_G.charSelect.character_add_palette_preset(E_MODEL_HEYN, PALETTE_HEYN)

local VOICETABLE_HEYN = {
    [CHAR_SOUND_OKEY_DOKEY] =        '1gameStart.mp3', -- Starting game
	[CHAR_SOUND_LETS_A_GO] =         '2startLevel.mp3', -- Starting level
	[CHAR_SOUND_GAME_OVER] =         '3gameOver.mp3', -- Game Overed
	[CHAR_SOUND_PUNCH_YAH] =         '4firstAttack.mp3', -- Punch 1
	[CHAR_SOUND_PUNCH_WAH] =         '5secondAttack.mp3', -- Punch 2
	[CHAR_SOUND_PUNCH_HOO] =         '6thirdAttk.mp3', -- Punch 3
	[CHAR_SOUND_YAH_WAH_HOO] =       '7jump1.mp3', -- First Jump Sounds
	[CHAR_SOUND_HOOHOO] =            '8jump2.mp3', -- Second jump sound
	[CHAR_SOUND_YAHOO_WAHA_YIPPEE] = '9jump3.mp3', -- Triple jump sounds
	[CHAR_SOUND_UH] =                '10softBonk.mp3', -- Soft wall bonk
	[CHAR_SOUND_UH2] =               '11quickClimb.mp3', -- Quick ledge get up
	[CHAR_SOUND_UH2_2] =             '12longJumpLand.mp3', -- Landing after long jump
	[CHAR_SOUND_DOH] =               '13hitWallHard.mp3', -- Hard wall bonk
	[CHAR_SOUND_OOOF] =              '14hitMidair.mp3', -- Attacked in air
	[CHAR_SOUND_OOOF2] =             '15bigBonkLanding.mp3', -- Land from hard bonk
	[CHAR_SOUND_HAHA] =              '16nailedLanding.mp3', -- Landing triple jump
	[CHAR_SOUND_HAHA_2] =            '17landInWater.mp3', -- Landing in water from big fall
	[CHAR_SOUND_YAHOO] =             '18longJump.mp3', -- Long jump
	[CHAR_SOUND_DOH] =               '19longJumpWall.mp3', -- Long jump wall bonk
	[CHAR_SOUND_WHOA] =              '20ledgeGrab.mp3', -- Grabbing ledge
	[CHAR_SOUND_EEUH] =              '21climbOver.mp3', -- Climbing over ledge
	[CHAR_SOUND_WAAAOOOW] =          '22longFall.mp3', -- Falling a long distance
	[CHAR_SOUND_TWIRL_BOUNCE] =      '23spring.mp3', -- Bouncing off of a flower spring
	[CHAR_SOUND_GROUND_POUND_WAH] =  '24airStomp.mp3', -- Ground Pound after startup
	[CHAR_SOUND_WAH2] =              '25throw.mp3', -- Throwing something
	[CHAR_SOUND_HRMM] =              '26lifting.mp3', -- Lifting something
	[CHAR_SOUND_HERE_WE_GO] =        '27bigCollectible.mp3', -- Star get
	[CHAR_SOUND_SO_LONGA_BOWSER] =   '28throwBadGuy.mp3', -- Throwing Bowser
--DAMAGE
	[CHAR_SOUND_ATTACKED] =          '29DAMAGED.mp3', -- Damaged
	[CHAR_SOUND_PANTING] =           '30panting.mp3', -- Low health
	[CHAR_SOUND_PANTING_COLD] =      '31cold.mp3', -- Getting cold
	[CHAR_SOUND_ON_FIRE] =           '32fire.mp3', -- Burned
--SLEEP SOUNDS
	[CHAR_SOUND_IMA_TIRED] =         '33sleepy.mp3', -- Mario feeling tired
	[CHAR_SOUND_YAWNING] =           '34yawn.mp3', -- Mario yawning before he sits down to sleep
	[CHAR_SOUND_SNORING1] =          '35snoreIn.mp3', -- Snore Inhale
	[CHAR_SOUND_SNORING2] =          '36snoreOut.mp3', -- Exhale
	[CHAR_SOUND_SNORING3] =          '37sleeptalk.mp3', -- Sleep talking / mumbling
--COUGHING (USED IN THE GAS MAZE)
	[CHAR_SOUND_COUGHING1] =         '38cough1.mp3', -- Cough take 1
	[CHAR_SOUND_COUGHING2] =         '39cough2.mp3', -- Cough take 2
	[CHAR_SOUND_COUGHING3] =         '40cough3.mp3', -- Cough take 3
--DEATH
	[CHAR_SOUND_DYING] =             '41dying.mp3', -- Dying from damage
	[CHAR_SOUND_DROWNING] =          '42drowning.mp3', -- Running out of air underwater
	[CHAR_SOUND_MAMA_MIA] =          '43booted.mp3' -- Booted out of level
}

CHAR_HEYN = _G.charSelect.character_add(
    "Heyn", -- Character Name
    "heyn", -- Description
    "Honi", -- Credits
    "FFFFFF",           -- Menu Color
    E_MODEL_HEYN,       -- Character Model
    CT_MARIO,           -- Override Character
    ICON_HEYN, -- Life Icon
    1.2                  -- Camera Scale
)

--if anims then charSelect.character_add_animations(E_MODEL_HEYN, anims) end
charSelect.character_add_graffiti(CHAR_HEYN, HEYN_GRAFFITI)
charSelect.character_add_voice(E_MODEL_HEYN, VOICETABLE_HEYN)