------------------------------------------------------------------
------------------------------------------------------------------
-- Themyscira_PLD ------------------------------------------------
----------------------------------------------------------d(^^d)--
------------------------------------------------------------------


----------------
---- Load ------
----------------

------------------------------------LOCKSTYLE------------------------------------------
local lockstyle = 2 
send_command('wait 4; input /lockstyleset ' .. lockstyle)

function sub_job_change(new, old)
    send_command('wait 2; input /lockstyleset ' .. lockstyle)
end

------------------------------------MACRO BOOK-----------------------------------------
send_command('input /macro book 2') 
send_command('wait 4; input /macro set 1') 

-------------------------------------NO HELP ON----------------------------------------
send_command('input /blockhelp on') 


----------------
---- SETS ------
----------------

function get_sets()

----------------------- IDLE SETS ----------------------

	IDLE_Index = 1
	sets.idle = {} 

	--
	--> Use "/console gs c cycleidle" to cycle modes!
	--

	IDLE_Set_Names = {"DT","MDT"}

	sets.idle.town = {
    ammo="Staunch Tathlum +1",
    head="Chev. Armet +3",
    body="Sakpata's Plate",
    hands="Chev. Gauntlets +3", 
    legs={ name="Chev. Cuisses +3", priority = 141},
    feet={ name="Rev. Leggings +4", priority = 127},
    neck={ name="Unmoving Collar +1", priority = 200},
    waist="Null Belt",
    right_ear={ name="Alabaster Earring", priority = 100},
    left_ear={ name="Etiolation Earring", priority = 50},
    right_ring="Shneddick Ring",
    left_ring={ name="Gelatinous Ring +1", priority = 100},
    back={ name="Rudianos's Mantle", 
	augments={'HP+60','Eva.+20 /Mag. Eva.+20','Mag. Evasion+10','Enmity+10','Occ. inc. resist. to stat. ailments+10',}},
}

	sets.idle.DT = sets.idle.town

	sets.idle.MDT = {
    ammo="Staunch Tathlum +1",
    head="Sakpata's Helm",
    body="Sakpata's Plate",
    hands="Sakpata's Gauntlets",
    legs="Sakpata's Cuisses",
    feet="Sakpata's Leggings",
    neck="Unmoving Collar +1",
    waist="Null Belt",
    left_ear="Etiolation Earring",
    right_ear="Alabaster Earring",
    left_ring="Apeile Ring +1",
    right_ring="Vexer Ring +1",
    back={ name="Rudianos's Mantle", augments={'HP+60','Eva.+20 /Mag. Eva.+20','Mag. Evasion+10','Enmity+10','Occ. inc. resist. to stat. ailments+10',}},
}


----------------------- WEAPON SETS --------------------

	WEP_Index = 1 
	sets.wep = {} 

	--
	--> Use "/console gs c cyclewep" to cycle modes!
	--

	WEP_Set_Names = {"PDT","MEVA","MDT","WSD","STUN"}

	sets.wep.PDT = {
    main="Burtgang",
    sub="Duban",
}	

	sets.wep.MEVA = {
    main="Malignance Sword",
    sub="Duban",
}	

	sets.wep.MDT = {
    main="Malignance Sword",
    sub="Aegis",
}	

	sets.wep.WSD = {
    main="Naegling",
    sub="Blurred Shield +1",
}	

	sets.wep.STUN = {
    main="Shining One",
    sub="Potent grip",
}	

	
----------------------- TP SETS ------------------------

	TP_Index = 1 
	sets.tp = {} 

	--
	--> Use "/console gs c cycletp" to cycle modes!
	--

	TP_Set_Names = {"DT","HYBRID","TP"}
	
	sets.tp.DT = sets.idle.DT
	
	sets.tp.HYBRID = {
    ammo="Coiste Bodhar",
    head="Chev. Armet +3",
    body="Sakpata's Plate",
    hands="Sakpata's Gauntlets", 
    legs="Chev. Cuisses +3", 
    feet="Rev. Leggings +4", 
    neck="Null loop",
    waist="Null Belt",
    right_ear="Alabaster Earring",
    left_ear="Crep. Earring",
    right_ring="Chirich Ring +1",
    left_ring="Gelatinous Ring +1",
    back="Null Shawl",
}

	sets.tp.TP = {
    ammo="Coiste Bodhar",
    head="Sakpata's Helm",
    body="Sakpata's Plate",
    hands="Sakpata's Gauntlets", 
    legs="Sakpata's Cuisses", 
    feet="Sakpata's Leggings", 
    neck="Null loop",
    waist="Null Belt",
    right_ear="Alabaster Earring",
    left_ear="Cessance earring",
    right_ring="Chirich Ring +1",
    left_ring="Chirich Ring",
    back="Null Shawl",
}
	

----------------------- ENMITY SETS --------------------

	sets.hate = {} 
	
	sets.hate.high = {
    ammo="Sapience orb",
    head="Souv. Schaller +1", 
    body="Souv. Cuirass +1", 
    hands="Souv. Handsch. +1", 
    legs="Rev. Breeches +3",
    feet="Chev. Sabatons +3",
    neck={ name="Unmoving Collar +1", priority = 200},
    waist={ name="Plat. Mog. Belt", priority = 1000},
    right_ear="Alabaster Earring",
    left_ear="Etiolation Earring",
    right_ring="Apeile Ring +1",
    left_ring="Gelatinous Ring +1",
    back={ name="Rudianos's Mantle", 
	augments={'HP+60','Eva.+20 /Mag. Eva.+20','Mag. Evasion+10','Enmity+10','Occ. inc. resist. to stat. ailments+10',}},
}


----------------------- WS SETS ------------------------
	
	sets.ws = {} 

	sets.ws.standard = {   
	ammo="Oshasha's Treatise",
    head="Nyame Helm",
    body="Nyame Mail",
    hands="Nyame Gauntlets",
    legs="Nyame flanchard",
    feet="Nyame sollerets",
    neck="Rep. Plat. Medal",
    waist="Sailfi Belt +1",
    left_ear="Moonshade Earring",
    right_ear="Alabaster Earring",
    right_ring="Epaminondas's Ring",
    left_ring="Cornelia's Ring",
    back="Alabaster mantle",
	}   
	
	sets.ws['Chant du Cygne'] = {
    ammo="Coiste Bodhar",
    head="Blistering Sallet +1",
    body="Sakpata's Plate",
    hands="Sakpata's Gauntlets",
    legs="Sakpata's Cuisses",
    feet="Sakpata's Leggings",
    neck="Light Gorget",
    waist="Light Belt",
    left_ear="Mache Earring +1",
    right_ear="Alabaster Earring",
    left_ring="Cornelia's Ring",
    right_ring="Murky Ring",
    back="Null Shawl",
}

	sets.ws['Atonement'] = sets.hate.high 


------------------- JOB ABILITY SETS -------------------

	sets.ja = {} 

	sets.ja['Accession'] = sets.hate.high
	sets.ja['Provoke'] = sets.hate.high
	sets.ja['Majesty'] = sets.hate.high
	sets.ja['Sepulcher'] = sets.hate.high
	sets.ja['Fealty'] = sets.hate.high
	sets.ja['Palisade'] = sets.hate.high
	sets.ja['Invincible'] = sets.hate.high
	sets.ja['Cover'] = sets.hate.high
	sets.ja['Rampart'] = set_combine(sets.hate.high, {head="Cab. Coronet +1",})  
	sets.ja['Divine Emblem'] = set_combine(sets.hate.high, {feet="Chev. Sabatons +3",})  
	sets.ja['Sentinel'] = set_combine(sets.hate.high, {feet="Cab. Leggings +2",})  
	sets.ja['Shield Bash'] = set_combine(sets.hate.high, {hands="Cab. Gauntlets +2",}) 
	sets.ja['Chivalry'] = set_combine(sets.hate.high, {hands="Cab. Gauntlets +2",})  	
	sets.ja['Holy Circle'] = set_combine(sets.hate.high, {feet="Rev. Leggings +4",})  


--------------------- FASTCAST SETS --------------------

	sets.fc = {} 

	sets.fc.standard = {
    ammo="Sapience orb", 
    head="Carmine Mask +1", 
    body={ name="Rev. Surcoat +3", priority = 250}, 
    hands="Odyssean gauntlets", 
    legs="Enif Cosciales", 
    feet="Chev. Sabatons +3", 
    neck="Voltsurge torque", 
    waist={ name="Plat. Mog. Belt", priority = 1000},
    right_ear="Alabaster Earring",
    left_ear="Loquac. Earring", 
    right_ring="Kishar Ring", 
    left_ring="Gelatinous Ring +1",
    back={ name="Rudianos's Mantle", augments={'"Fast Cast"+10',}}, 
}
	
	sets.fc['Healing Magic'] = set_combine(sets.fc.standard, {left_ear="Nourish. Earring +1",}) 


--------------------- MAGIC SETS -----------------------

	sets.ma = {} 
	
	sets.ma.SIRD = {
    ammo="Staunch Tathlum +1", 
    head="Souv. Schaller +1",  
    body="Chev. Cuirass +3", 
    hands="Souv. Handsch. +1", 
    legs="Carmine Cuisses +1", 
    feet="Chev. Sabatons +3", 
    neck="Moonbeam Necklace", 
    waist={ name="Plat. Mog. Belt", priority = 1000},
    left_ear="Knightly Earring", 
    right_ear="Alabaster Earring",
    left_ring="Apeile Ring +1", 
    right_ring="Murky Ring", 
    back={ name="Rudianos's Mantle", 
	augments={'HP+60','Eva.+20 /Mag. Eva.+20','Enmity+10','Spell interruption rate down-10%',}},
}

	sets.ma['Divine Magic'] = sets.ma.SIRD
	sets.ma['Enhancing Magic'] = sets.ma.SIRD
	sets.ma['Blue Magic'] = sets.ma.SIRD
	
	sets.ma['Healing Magic'] = {
    ammo="Staunch Tathlum +1",
    head="Souv. Schaller +1",
    body="Souv. Cuirass +1",
    hands="Macabre Gaunt. +1",
    legs="Carmine Cuisses +1", 
    feet="Odyssean Greaves",
    neck="Moonbeam Necklace",
    waist={ name="Plat. Mog. Belt", priority = 1000},
    left_ear="Knightly Earring",
    right_ear="Chev. Earring +1", 
    right_ring="Murky Ring",
    left_ring="Gelatinous Ring +1",
    back={ name="Rudianos's Mantle", 
	augments={'HP+60','Eva.+20 /Mag. Eva.+20','"Cure" potency +10%','Spell interruption rate down-10%',}},
}

	sets.ma['Phalanx'] = {
    main="Sakpata's sword",
    sub="Priwen",
    ammo="Staunch Tathlum +1",
    head="Souv. Schaller +1",
    body="Chev. Cuirass +3",
    hands="Souv. Handsch. +1", 
    legs="Sakpata's Cuisses",
    feet="Odyssean Greaves", 
    neck="Moonbeam Necklace",
    waist={ name="Plat. Mog. Belt", priority = 1000},
    left_ear="Knightly Earring",
    right_ear="Mimir Earring",
    right_ring="Murky Ring",
    left_ring="Stikini ring",
    back={ name="Rudianos's Mantle", 
	augments={'HP+60','Eva.+20 /Mag. Eva.+20','Enmity+10','Spell interruption rate down-10%',}},
}

end


-------------------
--   AREA List   --
-------------------

areas = {}

areas.towns = S{
    "Ru'Lude Gardens",
    "Upper Jeuno",
    "Lower Jeuno",
    "Port Jeuno",
    "Port Windurst",
    "Windurst Waters",
    "Windurst Woods",
    "Windurst Walls",
    "Heavens Tower",
    "Port San d'Oria",
    "Northern San d'Oria",
    "Southern San d'Oria",
    "Chateau d'Oraguille",
    "Port Bastok",
    "Bastok Markets",
    "Bastok Mines",
    "Metalworks",
    "Aht Urhgan Whitegate",
    "The Colosseum",
    "Tavnazian Safehold",
    "Nashmau",
    "Selbina",
    "Mhaura",
    "Norg",
    "Eastern Adoulin",
    "Western Adoulin",
    "Celennia Memorial Library",
    "Leafallia",
    "Silver Knife",
    "Mog Garden",
    "Feretory",
    "Kazham",
    "Rabao",
    "Chocobo Circuit",
    "Southern San d'Oria [S]",
    "Bastok Markets [S]",
    "Windurst Waters [S]",
}


---
--- PRECAST
---
function precast(spell)
-- Magic
	if spell.action_type == 'Magic' then 
		equip(sets.fc.standard) 
	end
	if sets.fc[spell.skill] then 
		equip(sets.fc[spell.skill]) 
	end
-- Weapon Skill
	if spell.type == 'WeaponSkill' and player.tp >= 1000 then 
		equip(sets.ws.standard) 
	end
	if sets.ws[spell.english] and player.tp >= 1000 then 
		equip(sets.ws[spell.english]) 	
	end
-- Job Ability
	if sets.ja[spell.type] then 
		equip(sets.ja[spell.type]) 
	end
	if sets.ja[spell.english] then 
		equip(sets.ja[spell.english]) 
	end
end

---
--- MIDCAST
---
function midcast(spell)
-- Magic
	if sets.ma[spell.skill] then 
		equip(sets.ma[spell.skill]) 
	end
	if sets.ma[spell.english] then 
		equip(sets.ma[spell.english]) 
	end
end

---
--- GEAR EQUIP HELPER
---
function equip_gear()
	if player.status == 'Engaged' then
		equip(sets.tp[TP_Set_Names[TP_Index]])
	elseif areas.towns:contains(world.area) then 
		equip(sets.idle.town) 
	else
		equip(sets.idle[IDLE_Set_Names[IDLE_Index]])
	end
	if sets.wep and sets.wep[WEP_Set_Names[WEP_Index]] then
		equip(sets.wep[WEP_Set_Names[WEP_Index]])
	end
end

---
--- AFTERCAST
---
function aftercast(spell)
	equip_gear()
end

---
--- STATUS CHANGE
---
function status_change(new, old)
	equip_gear()
end

---
--- cycle for TP and WEAPON set modes
---
function self_command(command)
    if command == 'cycletp' then 
        TP_Index = TP_Index +1 
        if TP_Index > #TP_Set_Names then TP_Index = 1 end 
        send_command('@input /echo ----- Engaged Set changed to -----> '..TP_Set_Names[TP_Index])
        equip_gear()
    elseif command == 'cyclewep' then 
		equip({sub = "empty"}) 
        WEP_Index = WEP_Index +1 
        if WEP_Index > #WEP_Set_Names then WEP_Index = 1 end 
        send_command('@input /echo ----- Weapon Set changed to -----> '..WEP_Set_Names[WEP_Index])
        equip_gear()
    elseif command == 'cycleidle' then 
        IDLE_Index = IDLE_Index +1 
        if IDLE_Index > #IDLE_Set_Names then IDLE_Index = 1 end 
        send_command('@input /echo ----- Idle Set changed to -----> '..IDLE_Set_Names[IDLE_Index])
        equip_gear()
    end
end


--
-- Zone Event Handler
--
function handle_zone_gear_swap(new_zone_id, old_zone_id)
    if areas and areas.towns and player then
        equip_gear()
    end
end

-- Register the zone change hook cleanly after all functions are fully loaded
my_zone_event = windower.register_event('zone change', handle_zone_gear_swap)

-- Safely clean up the background listener when changing jobs or reloading
function file_unload()
    if my_zone_event then
        windower.unregister_event(my_zone_event)
        my_zone_event = nil
        windower.add_to_chat(121, '--- Gearswap cleanup successful! ---')
    end
end 
