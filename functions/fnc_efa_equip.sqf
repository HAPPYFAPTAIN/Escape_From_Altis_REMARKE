params["_unit"];
removeAllWeapons _unit;
removeAllItems _unit;
removeAllAssignedItems _unit;
removeUniform _unit;
removeVest _unit;
removeBackpack _unit;
removeHeadgear _unit;
removeGoggles _unit;

if(_unit inArea greenZone or _unit inArea orangeZone or _unit inArea yellowZone) then
{
    _skill = scavDifficulty * 0.8;
    _unit setSkill _skill;
    
    if(random 100 > 45) then {_unit addGoggles selectRandom rvg_goggles};
    if(random 100 > 0) then {_unit addWeapon selectRandom weapons_lvl0};
    if(random 100 > 25) then {_unit addVest selectRandom vests_lvl0};
    if(random 100 > 35) then {_unit addHeadgear selectRandom helmets_lvl0};
    if(random 100 > 25) then {_unit addBackpack selectRandom backpacks_lvl0};
    if(random 100 > 50) then 
    {
        if (isClass(configFile >> "CfgPatches" >> "ace_main")) then
        {
            _unit additem "ACE_fieldDressing";
            _unit additem "ACE_fieldDressing";
        }
        else
        {
            _unit addItem "FirstAidKit";
        };
    };
    if(random 100 > 75) then 
    {
        if (isClass(configFile >> "CfgPatches" >> "ace_main")) then
        {
            _unit additem "ACE_fieldDressing";
            _unit additem "ACE_fieldDressing";
        }
        else
        {
            _unit addItem "FirstAidKit";
        };
    };
    _unifChance = 15;
    if (!((count rvg_uniforms_lv1) isEqualTo 0) && {random 100 < _unifChance}) then
    {
        _uniform = selectRandom rvg_uniforms_lv0;
        _unit forceAddUniform _uniform;
    }
    else
    {
        _uniform = selectRandom uniforms_lvl0;
        _unit forceAddUniform _uniform;
    };
    [_unit] spawn
    {
        params["_unit"];
        sleep 1;
        if(primaryWeapon _unit == "") exitWith {deleteVehicle _unit};
        _magazines = getArray(configFile >> "CfgWeapons" >> (currentWeapon _unit) >> "magazines");
        _unit addMagazines [selectRandom _magazines, selectRandom [3,4,5]];
        reload _unit;
        sleep 0.3;
        [_unit] call RVG_fnc_AddLoot;
    };
};

if(_unit inArea blueZone or _unit inArea purpleZone) then
{
    if(random 100 > 35) then {_unit addGoggles selectRandom rvg_goggles};
    if(random 100 > 0) then {_unit addWeapon selectRandom weapons_lvl1};
    if(random 100 > 15) then {_unit addVest selectRandom vests_lvl1};
    if(random 100 > 20) then {_unit addHeadgear selectRandom helmets_lvl1};
    if(random 100 > 18) then {_unit addBackpack selectRandom backpacks_lvl1};
    if(random 100 > 15) then {_unit addItem "FirstAidKit"};
    if(random 100 > 50) then {_unit addItem "FirstAidKit"};
    _unifChance = 35;
    if (!((count rvg_uniforms_lv1) isEqualTo 0) && {random 100 < _unifChance}) then
    {
        _uniform = selectRandom rvg_uniforms_lv1;
        _unit forceAddUniform _uniform;
    }
    else
    {
        _uniform = selectRandom rvg_uniforms_lv0;
        _unit forceAddUniform _uniform;
    };
    [_unit] spawn
    {
        params["_unit"];
        sleep 1;
        if(primaryWeapon _unit == "") exitWith {deleteVehicle _unit};
        _magazines = getArray(configFile >> "CfgWeapons" >> (currentWeapon _unit) >> "magazines");
        _unit addMagazines [selectRandom _magazines, selectRandom [3,4,5,6]];
        reload _unit;
        sleep 0.3;
        [_unit] call RVG_fnc_AddLoot;
        [_unit] call RVG_fnc_AddLoot;
    };
};


if(_unit inArea redZone or _unit inArea blackZone) then
{
    _skill = scavDifficulty * 1.8;
    _unit setSkill _skill;
    if(random 100 > 10) then {_unit addGoggles selectRandom rvg_goggles};
    if(random 100 > 0) then {_unit addWeapon selectRandom weapons_lvl2};
    if(random 100 > 10) then {_unit addVest selectRandom vests_lvl2};
    if(random 100 > 10) then {_unit addHeadgear selectRandom helmets_lvl2};
    if(random 100 > 10) then {_unit addBackpack selectRandom backpacks_lvl2};
    if(random 100 > 60) then {_unit addItem "FirstAidKit"};
    if(random 100 > 50) then {_unit addItem "FirstAidKit"};
    _unifChance = 75;
    if (!((count rvg_uniforms_lv1) isEqualTo 0) && {random 100 < _unifChance}) then
    {
        _uniform = selectRandom rvg_uniforms_lv1;
        _unit forceAddUniform _uniform;
    }
    else
    {
        _uniform = selectRandom rvg_uniforms_lv0;
        _unit forceAddUniform _uniform;
    };
    [_unit] spawn
    {
        params["_unit"];
        sleep 1;
        if(primaryWeapon _unit == "" or uniform _unit == "") exitWith {deleteVehicle _unit};
        _magazines = getArray(configFile >> "CfgWeapons" >> (currentWeapon _unit) >> "magazines");
        _unit addMagazines [selectRandom _magazines, selectRandom [3,4,5,6]];
        reload _unit;
        sleep 0.3;
        [_unit] call RVG_fnc_AddLoot;
        [_unit] call RVG_fnc_AddLoot;
    };
};

if(_unit inArea redZone or _unit inArea blackZone or _unit inArea blueZone or _unit inArea purpleZone or _unit inArea greenZone or _unit inArea orangeZone or _unit inArea yellowZone) exitWith {true;};
if(random 100 > 45) then {_unit addGoggles selectRandom rvg_goggles};
if(random 100 > 0) then {_unit addWeapon selectRandom weapons_lvl0};
if(random 100 > 25) then {_unit addVest selectRandom vests_lvl0};
if(random 100 > 35) then {_unit addHeadgear selectRandom helmets_lvl0};
if(random 100 > 25) then {_unit addBackpack selectRandom backpacks_lvl0};
if(random 100 > 50) then 
{
    if (isClass(configFile >> "CfgPatches" >> "ace_main")) then
    {
        _unit additem "ACE_fieldDressing";
        _unit additem "ACE_fieldDressing";
    }
    else
    {
        _unit addItem "FirstAidKit";
    };
};
if(random 100 > 75) then 
{
    if (isClass(configFile >> "CfgPatches" >> "ace_main")) then
    {
        _unit additem "ACE_fieldDressing";
        _unit additem "ACE_fieldDressing";
    }
    else
    {
        _unit addItem "FirstAidKit";
    };
};
if (!((count rvg_uniforms_lv1) isEqualTo 0) && {random 100 < 15}) then
{
    _uniform = selectRandom rvg_uniforms_lv1;
    _unit forceAddUniform _uniform;
}
else
{
    _uniform = selectRandom rvg_uniforms_lv0;
    _unit forceAddUniform _uniform;
};
[_unit] spawn
{
    params["_unit"];
    sleep 1;
    if(primaryWeapon _unit == "") exitWith {deleteVehicle _unit};
    _magazines = getArray(configFile >> "CfgWeapons" >> (currentWeapon _unit) >> "magazines");
    _unit addMagazines [selectRandom _magazines, selectRandom [3,4,5]];
    reload _unit;
    sleep 0.3;
    [_unit] call RVG_fnc_AddLoot;
};
true;
