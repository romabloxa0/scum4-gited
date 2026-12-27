
local OVERLAY_SKINS = {
	sonic    = "tails",
	tails    = "supertails",
	knuckles = "superknux",
}
local FALLBACK_SKIN = nil   -- used for skins not listed above (nil = leave them alone)
local COPY_COLOR    = true  -- copy the player's (super) colour onto the overlay
local FULLBRIGHT    = true  -- draw the overlay unaffected by sector light

local function overlaySkinFor(mo)
	local name = OVERLAY_SKINS[mo.skin] or FALLBACK_SKIN
	if name and skins[name] then
		return name
	end
	return nil
end

local function restore(player)
	local ov = player.sov
	if ov and ov.valid then
		P_RemoveMobj(ov)
	end
	player.sov = nil
	if player.sov_hid then
		player.sov_hid = nil
		local mo = player.mo
		if mo and mo.valid then
			mo.flags2 = mo.flags2 & ~MF2_DONTDRAW
		end
	end
end

addHook("ThinkFrame", function()
	for player in players.iterate do
		local mo = player.mo
		local skin = nil

		if mo and mo.valid
		and player.playerstate == PST_LIVE
		and player.powers[pw_super] ~= 0 then
			skin = overlaySkinFor(mo)
		end

		if not skin then
			if player.sov or player.sov_hid then
				restore(player)
			end
		else
			local ov = player.sov
			if not (ov and ov.valid) then
				ov = P_SpawnMobj(mo.x, mo.y, mo.z, MT_OVERLAY)
				ov.target = mo
				player.sov = ov
			end

			ov.skin    = skin
			ov.sprite  = SPR_PLAY
			ov.sprite2 = mo.sprite2
			ov.frame   = mo.frame
			if FULLBRIGHT then
				ov.frame = ov.frame | FF_FULLBRIGHT
			end
			ov.angle = mo.angle
			ov.scale = mo.scale
			if COPY_COLOR then
				ov.color = mo.color
			else
				ov.color = skins[skin].prefcolor
			end

			local flags2 = (ov.flags2 & ~(MF2_OBJECTFLIP | MF2_DONTDRAW))
				| (mo.flags2 & MF2_OBJECTFLIP)
			if player.powers[pw_flashing] > 0
			and player.powers[pw_flashing] < flashingtics
			and (leveltime & 1) then
				flags2 = flags2 | MF2_DONTDRAW
			end
			ov.flags2 = flags2

			mo.flags2 = mo.flags2 | MF2_DONTDRAW
			player.sov_hid = true
		end
	end
end)
