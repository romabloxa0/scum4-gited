-- RETRO BLAST: enemies + gimmicks (map placement uses thing types 3900-3911)
freeslot(
 "MT_RB_GOOMBA","S_RB_GOOMBA1","S_RB_GOOMBA2","S_RB_GOOMBADEAD","SPR_RBGM",
 "MT_RB_PIRANHA","S_RB_PIRANHA1","S_RB_PIRANHA2","SPR_RBPR",
 "MT_RB_BULLETGEN","MT_RB_BULLET","S_RB_BULLET","SPR_RBBL",
 "MT_RB_PODOBOO","S_RB_PODOBOO","SPR_RBPD",
 "MT_RB_THWOMP","S_RB_THWOMP","SPR_RBTW",
 "MT_RB_FIREBAR","MT_RB_FIRE","S_RB_FIRE","SPR_RBFB",
 "MT_RB_DASH","MT_RB_JUMP","S_RB_JUMP1","S_RB_JUMP2","SPR_RBJP",
 "MT_RB_QBLOCK","S_RB_QB1","S_RB_QB2","S_RB_QBUSED","SPR_RBQB",
 "MT_RB_LIFT","MT_RB_LIFTV","S_RB_LIFT","SPR_RBLF",
 "MT_RB_WARP","MT_RB_WARPEXIT","S_RB_INVIS"
)

local INVIS = MF_NOGRAVITY|MF_NOBLOCKMAP|MF_SCENERY
local S = setmetatable({}, {__mode = "k"})   -- per-object scratch data

states[S_RB_INVIS] = {sprite = SPR_NULL, frame = A, tics = -1, nextstate = S_RB_INVIS}

-- Goomba-style walker ------------------------------------------------------
states[S_RB_GOOMBA1] = {sprite = SPR_RBGM, frame = A, tics = 8, nextstate = S_RB_GOOMBA2}
states[S_RB_GOOMBA2] = {sprite = SPR_RBGM, frame = B, tics = 8, nextstate = S_RB_GOOMBA1}
states[S_RB_GOOMBADEAD] = {sprite = SPR_RBGM, frame = C, tics = 30, nextstate = S_NULL}
mobjinfo[MT_RB_GOOMBA] = {
--$Name mario goomba retro
--$Sprite RBGMA0
--$Category SCUM Objects
 doomednum = 3900, spawnstate = S_RB_GOOMBA1, spawnhealth = 1,
 deathstate = S_RB_GOOMBADEAD, deathsound = sfx_pop,
 speed = 2*FRACUNIT, radius = 22*FRACUNIT, height = 44*FRACUNIT, mass = 100,
 flags = MF_ENEMY|MF_SHOOTABLE|MF_SPECIAL
}

-- Piranha plant (hazard that pops out of a pipe) -------------------------------
states[S_RB_PIRANHA1] = {sprite = SPR_RBPR, frame = A, tics = 6, nextstate = S_RB_PIRANHA2}
states[S_RB_PIRANHA2] = {sprite = SPR_RBPR, frame = B, tics = 6, nextstate = S_RB_PIRANHA1}
mobjinfo[MT_RB_PIRANHA] = {
--$Name retro mario plant
--$Sprite RBPRA0
--$Category SCUM Objects
 doomednum = 3901, spawnstate = S_RB_PIRANHA1, spawnhealth = 1,
 radius = 22*FRACUNIT, height = 70*FRACUNIT, mass = 100,
 flags = MF_NOGRAVITY|MF_NOBLOCKMAP
}

-- Bullet cannon + bullet -----------------------------------------------------------
states[S_RB_BULLET] = {sprite = SPR_RBBL, frame = A, tics = -1, nextstate = S_RB_BULLET}
mobjinfo[MT_RB_BULLET] = {
 doomednum = -1, spawnstate = S_RB_BULLET, spawnhealth = 1,
 deathstate = S_XPLD1, deathsound = sfx_pop,
 radius = 20*FRACUNIT, height = 34*FRACUNIT, mass = 100,
 flags = MF_ENEMY|MF_SHOOTABLE|MF_NOGRAVITY|MF_SPECIAL
}
mobjinfo[MT_RB_BULLETGEN] = {
--$Name retro mario pew pew
--$Sprite RBBLA0
--$Category SCUM Objects
 doomednum = 3902, spawnstate = S_RB_INVIS, spawnhealth = 1,
 radius = 8*FRACUNIT, height = 8*FRACUNIT, flags = INVIS
}

-- Podoboo (lava fireball) -------------------------------------------------------------
states[S_RB_PODOBOO] = {sprite = SPR_RBPD, frame = A, tics = -1, nextstate = S_RB_PODOBOO}
mobjinfo[MT_RB_PODOBOO] = {
--$Name retro fireballs
--$Sprite RBPDA0
--$Category SCUM Objects
 doomednum = 3903, spawnstate = S_RB_PODOBOO, spawnhealth = 1,
 radius = 16*FRACUNIT, height = 40*FRACUNIT, flags = MF_NOGRAVITY|MF_NOBLOCKMAP
}

-- Thwomp --------------------------------------------------------------------------------
states[S_RB_THWOMP] = {sprite = SPR_RBTW, frame = A, tics = -1, nextstate = S_RB_THWOMP}
mobjinfo[MT_RB_THWOMP] = {
--$Name retro mario gray block
--$Sprite RBTWA0
--$Category SCUM Objects
 doomednum = 3904, spawnstate = S_RB_THWOMP, spawnhealth = 1,
 radius = 30*FRACUNIT, height = 60*FRACUNIT, flags = MF_NOGRAVITY|MF_NOBLOCKMAP
}

-- Rotating fire bar -----------------------------------------------------------------------
states[S_RB_FIRE] = {sprite = SPR_RBFB, frame = A, tics = -1, nextstate = S_RB_FIRE}
mobjinfo[MT_RB_FIRE] = {
 doomednum = -1, spawnstate = S_RB_FIRE, spawnhealth = 1,
 radius = 12*FRACUNIT, height = 24*FRACUNIT, flags = MF_NOGRAVITY|MF_NOBLOCKMAP
}
mobjinfo[MT_RB_FIREBAR] = {
--$Name retro fire rotate
--$Sprite RBFBA0
--$Category SCUM Objects
 doomednum = 3905, spawnstate = S_RB_INVIS, spawnhealth = 1,
 radius = 8*FRACUNIT, height = 8*FRACUNIT, flags = INVIS
}

-- Dash panel (invisible trigger on a MRDASHF floor), jump pad ------------------------------
mobjinfo[MT_RB_DASH] = {
--$Name retro go fast pad
--$Sprite TVDSB0
--$Category SCUM Objects
 doomednum = 3906, spawnstate = S_RB_INVIS, spawnhealth = 1,
 radius = 48*FRACUNIT, height = 16*FRACUNIT, flags = INVIS
}
states[S_RB_JUMP1] = {sprite = SPR_RBJP, frame = A, tics = -1, nextstate = S_RB_JUMP1}
states[S_RB_JUMP2] = {sprite = SPR_RBJP, frame = B, tics = 8, nextstate = S_RB_JUMP1}
mobjinfo[MT_RB_JUMP] = {
--$Name retro springy jumpy
--$Sprite RBJPA0
--$Category SCUM Objects
 doomednum = 3907, spawnstate = S_RB_JUMP1, spawnhealth = 1,
 radius = 24*FRACUNIT, height = 20*FRACUNIT, flags = MF_NOGRAVITY|MF_NOBLOCKMAP
}

-- ? block ----------------------------------------------------------------------------------------
states[S_RB_QB1] = {sprite = SPR_RBQB, frame = A, tics = 14, nextstate = S_RB_QB2}
states[S_RB_QB2] = {sprite = SPR_RBQB, frame = B, tics = 14, nextstate = S_RB_QB1}
states[S_RB_QBUSED] = {sprite = SPR_RBQB, frame = C, tics = -1, nextstate = S_RB_QBUSED}
mobjinfo[MT_RB_QBLOCK] = {
--$Name retro ? block
--$Sprite RBQBA0
--$Category SCUM Objects
 doomednum = 3908, spawnstate = S_RB_QB1, spawnhealth = 1,
 radius = 24*FRACUNIT, height = 48*FRACUNIT, flags = MF_SOLID|MF_NOGRAVITY
}

-- Lifts (3909 = horizontal along thing angle, 3910 = vertical) -----------------------------------
states[S_RB_LIFT] = {sprite = SPR_RBLF, frame = A, tics = -1, nextstate = S_RB_LIFT}
mobjinfo[MT_RB_LIFT] = {
--$Name retro horizontal movemove
--$Sprite RBLFA0
--$Category SCUM Objects
 doomednum = 3909, spawnstate = S_RB_LIFT, spawnhealth = 1,
 radius = 48*FRACUNIT, height = 24*FRACUNIT, flags = MF_SOLID|MF_NOGRAVITY
}
mobjinfo[MT_RB_LIFTV] = {
--$Name retro vertical movemove
--$Sprite RBLFA0
--$Category SCUM Objects
 doomednum = 3910, spawnstate = S_RB_LIFT, spawnhealth = 1,
 radius = 48*FRACUNIT, height = 24*FRACUNIT, flags = MF_SOLID|MF_NOGRAVITY
}

-- Warp pipe (3911) + exit marker (3912): stand on the pipe and press SPIN -------------------------
mobjinfo[MT_RB_WARP] = {
--$Name mario warp retr
--$Sprite HMMA0
--$Category SCUM Objects
 doomednum = 3911, spawnstate = S_RB_INVIS, spawnhealth = 1,
 radius = 32*FRACUNIT, height = 16*FRACUNIT, flags = INVIS
}
mobjinfo[MT_RB_WARPEXIT] = {
--$Name warp out exit retor
--$Sprite HMMA0
--$Category SCUM Objects
 doomednum = 3912, spawnstate = S_RB_INVIS, spawnhealth = 1,
 radius = 8*FRACUNIT, height = 8*FRACUNIT, flags = INVIS
}

-- helpers -----------------------------------------------------------------------------------------
local function iabs(v) if v < 0 then return -v end return v end

local function sound(mo, a, b)
	local s = a or b
	if s then S_StartSound(mo, s) end
end

local function touching(a, b)
	local r = a.radius + b.radius
	if iabs(a.x - b.x) > r or iabs(a.y - b.y) > r then return false end
	if a.z > b.z + b.height or b.z > a.z + a.height then return false end
	return true
end

local function hurt_players(mo, source)
	for p in players.iterate do
		local pm = p.mo
		if pm and pm.valid and pm.health > 0 and touching(mo, pm) then
			P_DamageMobj(pm, mo, source or mo)
		end
	end
end

local function near_player(mo, dist)
	for p in players.iterate do
		local pm = p.mo
		if pm and pm.valid and pm.health > 0
		and R_PointToDist2(mo.x, mo.y, pm.x, pm.y) < dist then
			return true
		end
	end
	return false
end

local function floor_here(x, y)
	return R_PointInSubsector(x, y).sector.floorheight
end

-- Goomba ---------------------------------------------------------------------------------------
addHook("MobjThinker", function(mo)
	if not (mo and mo.valid) or mo.health <= 0 then return end
	local ang = mo.angle
	local fx = mo.x + FixedMul(cos(ang), 30*FRACUNIT)
	local fy = mo.y + FixedMul(sin(ang), 30*FRACUNIT)
	local fl = floor_here(fx, fy)
	if fl < mo.z - 40*FRACUNIT or fl > mo.z + 24*FRACUNIT then
		mo.angle = $ + ANGLE_180
		ang = mo.angle
	end
	P_InstaThrust(mo, ang, 2*FRACUNIT)
end, MT_RB_GOOMBA)

-- Piranha: pops out of the pipe, hides when a player stands close ----------------------------------
addHook("MobjThinker", function(mo)
	if not (mo and mo.valid) then return end
	local s = S[mo]
	if not s then s = {z = mo.z}; S[mo] = s end
	local t = (leveltime + (mo.x >> 16)) % 150
	local up = 0
	if t < 24 then up = t * FRACUNIT / 24
	elseif t < 84 then up = FRACUNIT
	elseif t < 108 then up = (108 - t) * FRACUNIT / 24 end
	if up > 0 and near_player(mo, 90*FRACUNIT) and t < 24 then up = 0 end
	P_MoveOrigin(mo, mo.x, mo.y, s.z - 72*FRACUNIT + FixedMul(72*FRACUNIT, up))
	if up > FRACUNIT/3 then hurt_players(mo) end
end, MT_RB_PIRANHA)

-- Bullet cannon ----------------------------------------------------------------------------------------------
addHook("MobjThinker", function(mo)
	if not (mo and mo.valid) then return end
	if (leveltime + (mo.x >> 16)) % 150 == 0 and near_player(mo, 1800*FRACUNIT) then
		local b = P_SpawnMobj(mo.x, mo.y, mo.z, MT_RB_BULLET)
		b.angle = mo.angle
		sound(mo, sfx_cannon, sfx_pop)
	end
end, MT_RB_BULLETGEN)

addHook("MobjThinker", function(mo)
	if not (mo and mo.valid) or mo.health <= 0 then return end
	P_InstaThrust(mo, mo.angle, 12*FRACUNIT)
	mo.extravalue1 = $ + 1
	if mo.extravalue1 > 300 then P_RemoveMobj(mo) end
end, MT_RB_BULLET)

-- Podoboo ----------------------------------------------------------------------------------------------------
addHook("MobjThinker", function(mo)
	if not (mo and mo.valid) then return end
	local s = S[mo]
	if not s then s = {z = mo.z}; S[mo] = s end
	local t = (leveltime + (mo.x >> 16)) % 150
	if t < 70 then
		local u = t * FRACUNIT / 70
		local h = FixedMul(FixedMul(u, FRACUNIT - u), 4*240*FRACUNIT)
		P_MoveOrigin(mo, mo.x, mo.y, s.z + h)
		mo.frame = (t > 35) and B or A
		hurt_players(mo)
	else
		P_MoveOrigin(mo, mo.x, mo.y, s.z - 100*FRACUNIT)
	end
end, MT_RB_PODOBOO)

-- Thwomp ------------------------------------------------------------------------------------------------------
addHook("MobjThinker", function(mo)
	if not (mo and mo.valid) then return end
	local s = S[mo]
	if not s then s = {z = mo.z, mode = 0, timer = 0}; S[mo] = s end
	local ground = floor_here(mo.x, mo.y)
	if s.mode == 0 then
		mo.frame = A
		for p in players.iterate do
			local pm = p.mo
			if pm and pm.valid and pm.health > 0
			and R_PointToDist2(mo.x, mo.y, pm.x, pm.y) < 96*FRACUNIT
			and pm.z < mo.z then
				s.mode = 1
			end
		end
	elseif s.mode == 1 then
		mo.frame = B
		local nz = mo.z - 22*FRACUNIT
		if nz <= ground then nz = ground; s.mode = 2; s.timer = 35; sound(mo, sfx_pstop, sfx_pop) end
		P_MoveOrigin(mo, mo.x, mo.y, nz)
	elseif s.mode == 2 then
		s.timer = $ - 1
		if s.timer <= 0 then s.mode = 3 end
	else
		mo.frame = A
		local nz = mo.z + 4*FRACUNIT
		if nz >= s.z then nz = s.z; s.mode = 0 end
		P_MoveOrigin(mo, mo.x, mo.y, nz)
	end
	hurt_players(mo)
end, MT_RB_THWOMP)

-- Fire bar ----------------------------------------------------------------------------------------------------
addHook("MobjThinker", function(mo)
	if not (mo and mo.valid) then return end
	if not S[mo] then
		S[mo] = true
		for i = 1, 6 do
			local f = P_SpawnMobj(mo.x, mo.y, mo.z, MT_RB_FIRE)
			f.target = mo
			f.extravalue1 = i * 24
		end
	end
end, MT_RB_FIREBAR)

addHook("MobjThinker", function(mo)
	if not (mo and mo.valid) then return end
	local c = mo.target
	if not (c and c.valid) then P_RemoveMobj(mo) return end
	local a = FixedAngle(((leveltime * 3) % 360) * FRACUNIT)
	local r = mo.extravalue1 * FRACUNIT
	P_MoveOrigin(mo, c.x + FixedMul(r, cos(a)), c.y + FixedMul(r, sin(a)), c.z)
	hurt_players(mo, c)
end, MT_RB_FIRE)

-- Dash panel --------------------------------------------------------------------------------------------------
addHook("MobjThinker", function(mo)
	if not (mo and mo.valid) then return end
	for p in players.iterate do
		local pm = p.mo
		if pm and pm.valid and pm.health > 0
		and R_PointToDist2(mo.x, mo.y, pm.x, pm.y) < 56*FRACUNIT
		and iabs(pm.z - mo.z) < 32*FRACUNIT then
			if R_PointToDist2(0, 0, pm.momx, pm.momy) < 40*FRACUNIT then
				sound(pm, sfx_spdpad, sfx_spring)
			end
			P_InstaThrust(pm, mo.angle, 48*FRACUNIT)
		end
	end
end, MT_RB_DASH)

-- Jump pad ---------------------------------------------------------------------------------------------------------
addHook("MobjThinker", function(mo)
	if not (mo and mo.valid) then return end
	if mo.extravalue1 > 0 then mo.extravalue1 = $ - 1 return end
	for p in players.iterate do
		local pm = p.mo
		if pm and pm.valid and pm.health > 0
		and R_PointToDist2(mo.x, mo.y, pm.x, pm.y) < 40*FRACUNIT
		and pm.z >= mo.z - 8*FRACUNIT and pm.z <= mo.z + mo.height + 8*FRACUNIT then
			pm.momz = 24*FRACUNIT
			p.pflags = $ & ~(PF_JUMPED|PF_SPINNING|PF_STARTJUMP|PF_THOKKED)
			pm.state = S_PLAY_SPRING
			mo.state = S_RB_JUMP2
			mo.extravalue1 = 12
			sound(mo, sfx_spring)
		end
	end
end, MT_RB_JUMP)

-- ? block: bump it from below -----------------------------------------------------------------------------------------
addHook("MobjThinker", function(mo)
	if not (mo and mo.valid) then return end
	if S[mo] then return end
	for p in players.iterate do
		local pm = p.mo
		if pm and pm.valid and pm.health > 0 and not P_IsObjectOnGround(pm) then
			local head = pm.z + pm.height
			if iabs(pm.x - mo.x) < mo.radius + pm.radius
			and iabs(pm.y - mo.y) < mo.radius + pm.radius
			and head >= mo.z - 4*FRACUNIT and head <= mo.z + 12*FRACUNIT then
				S[mo] = true
				mo.state = S_RB_QBUSED
				pm.momz = -pm.momz / 2
				for i = 0, 4 do
					local r = P_SpawnMobj(mo.x, mo.y, mo.z + mo.height + 8*FRACUNIT, MT_FLINGRING)
					local a = FixedAngle(i * 72 * FRACUNIT)
					P_InstaThrust(r, a, 4*FRACUNIT)
					r.momz = 9*FRACUNIT
					r.fuse = 8*TICRATE
				end
				sound(mo, sfx_itemup, sfx_pop)
				return
			end
		end
	end
end, MT_RB_QBLOCK)

-- Lifts ---------------------------------------------------------------------------------------------------------------------
local function carry(mo, dx, dy, dz)
	for p in players.iterate do
		local pm = p.mo
		if pm and pm.valid and pm.health > 0
		and iabs(pm.x - mo.x) < mo.radius + pm.radius
		and iabs(pm.y - mo.y) < mo.radius + pm.radius
		and iabs(pm.z - (mo.z + mo.height)) <= 6*FRACUNIT then
			P_MoveOrigin(pm, pm.x + dx, pm.y + dy, pm.z + dz)
		end
	end
end

addHook("MobjThinker", function(mo)
	if not (mo and mo.valid) then return end
	local s = S[mo]
	if not s then s = {x = mo.x, y = mo.y, z = mo.z}; S[mo] = s end
	local deg = (leveltime * 2 + (s.x >> 16)) % 360
	local off = FixedMul(120*FRACUNIT, sin(FixedAngle(deg * FRACUNIT)))
	local nx = s.x + FixedMul(off, cos(mo.angle))
	local ny = s.y + FixedMul(off, sin(mo.angle))
	carry(mo, nx - mo.x, ny - mo.y, 0)
	P_MoveOrigin(mo, nx, ny, mo.z)
end, MT_RB_LIFT)

addHook("MobjThinker", function(mo)
	if not (mo and mo.valid) then return end
	local s = S[mo]
	if not s then s = {x = mo.x, y = mo.y, z = mo.z}; S[mo] = s end
	local deg = (leveltime * 2 + (s.x >> 16)) % 360
	local nz = s.z + FixedMul(96*FRACUNIT, sin(FixedAngle(deg * FRACUNIT)))
	carry(mo, 0, 0, nz - mo.z)
	P_MoveOrigin(mo, mo.x, mo.y, nz)
end, MT_RB_LIFTV)

-- Warp pipes ----------------------------------------------------------------------------------------------------------------------
local exits = {}
addHook("MapChange", function() exits = {} end)
addHook("MobjSpawn", function(mo) table.insert(exits, mo) end, MT_RB_WARPEXIT)

addHook("MobjThinker", function(mo)
	if not (mo and mo.valid) then return end
	for p in players.iterate do
		local pm = p.mo
		if pm and pm.valid and pm.health > 0
		and (p.cmd.buttons & BT_SPIN)
		and R_PointToDist2(mo.x, mo.y, pm.x, pm.y) < 40*FRACUNIT
		and iabs(pm.z - mo.z) < 16*FRACUNIT then
			local best
			for _, e in ipairs(exits) do
				if e and e.valid and e.x > mo.x and (not best or e.x < best.x) then best = e end
			end
			if best then
				sound(pm, sfx_mixup, sfx_spring)
				P_TeleportMove(pm, best.x, best.y, best.z)
				pm.momx = 0; pm.momy = 0; pm.momz = 0
			end
		end
	end
end, MT_RB_WARP)

-- Lava / pit kill: any floor named MRLAVAF is deadly -----------------------------------------------------------------------------------
addHook("PlayerThink", function(p)
	local pm = p.mo
	if not (pm and pm.valid) or pm.health <= 0 then return end
	local sec = R_PointInSubsector(pm.x, pm.y).sector
	if sec.floorpic == "MRLAVAF" and pm.z <= sec.floorheight + 6*FRACUNIT then
		P_KillMobj(pm)
	end
end)
