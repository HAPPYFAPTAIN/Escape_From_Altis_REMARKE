if !(hasInterface) exitWith {};
rvg_noLootString = [
"You found nothing.",
"Nothing here...",
"Empty...",
"Nothing but junk.",
"It's empty."
];

foodCtnrs = [
"icebox_f.p3d",
"fridge.p3d",
"kitchenstove_elec.p3d",
"icebox.p3d",
"fishinggear_01_f.p3d",
"fishinggear_02_f.p3d",
"fridge_01_f.p3d",
//gm
"gm_euro_furniture_refrigerator_01.p3d",
"gm_euro_furniture_refrigerator_02.p3d"
];

fnc_findNearestBldCat = {
	_bldCategory = 0;
	_nearby = nearestObjects [_this, bldsReg_A3, 25];
	if !(_nearby isEqualTo []) then {
		_b = _nearby # 0;
		_class = typeOf _b;
		if (_class in bldsReg_A3) then {
			_index = bldsReg_A3 find _class;
			_bldCategory = (frntData_A3 # _index) # 1;
		};
	};
	_bldCategory
};

fnc_lootSearchAction = [
	player,
	"Search",
	"\a3\ui_f\data\IGUI\Cfg\holdactions\holdAction_search_ca.paa",
	"\a3\ui_f\data\IGUI\Cfg\holdactions\holdAction_search_ca.paa",
	"!isnil 'rvg_lootTarget'",
	"!isnil 'rvg_lootTarget'",
	{
		nul = [] spawn {
			if (isNil "rvg_lootTarget") exitWith {};
			_obj = rvg_lootTarget # 0;
			titleText ["", "PLAIN DOWN"];
			player playAction "gear";
			_sound = "ravage\sounds\rum" + str(ceil(random 8)) + ".ogg";
			playSound3D [_sound, player, false, getPosASL player, 1, 1, 10];
		};
	},
	{},
	{
		nul = [] spawn {
			_obj = rvg_lootTarget # 0;
			_objpos = getPosASL _obj;
			if (isnil {missionNamespace getVariable ("dailyLootManager_" + str _objpos)}) then {
				missionNamespace setVariable ["dailyLootManager_" + str _objpos, _objpos, true];
				missionNamespace setVariable ["rvgLootTimeStamp_" + str _objpos, date # 2, true];
				_lootCat = _obj getVariable ["_bldCategory", player call fnc_findNearestBldCat];
				_lootType = [0,1,2,3,4] selectRandomWeighted (spawnClassChance_list # _lootCat);
				if (random 100 <= ((spawnClassChance_list # _lootCat) # _lootType)) then {
					if ((rvg_lootTarget # 1) in foodCtnrs) then {
						_lootholder addItemCargoGlobal [selectRandom rvg_items,2];
					};
					_lootholder = createVehicle ["GroundWeaponHolder", getPosATL player, [], 0, "CAN_COLLIDE"];
                    _randomLoot = selectRandomWeighted[1,2,3];
                    if(_lootType == 0) then {
                        _lootholder addBackpackCargoGlobal [selectRandom rvg_backpacks,1];
                    };
                    if(_lootType == 1) then {
                        _lootholder addItemCargoGlobal [selectRandom rvg_weapons,1];
                    };
                    if(_lootType == 2) then {
                        _lootholder addItemCargoGlobal [selectRandom rvg_items,_randomLoot];
                    };
                    if(_lootType == 3) then {
                        _lootholder addItemCargoGlobal [selectRandom rvg_vests,1];
                    };
                    if(_lootType == 4) then {
                        _lootholder addItemCargoGlobal [selectRandom rvg_headGears,_randomLoot];
                    };

					_lootholder setVariable ["_uncheckedLoot", [_lootCat, _lootType], true];
					[_lootholder, {loot_to_clean pushBack _this}] remoteExec ["bis_fnc_call", 2];
					missionNameSpace setVariable ["foundLoot" + str _objpos, _lootholder, true];
				};
			} else {
				if (date # 2 != missionNamespace getVariable ("rvgLootTimeStamp_" + str _objpos)) then {
					missionNamespace setVariable ["dailyLootManager_" + str _objpos, nil, true];
					missionNamespace setVariable ["rvgLootTimeStamp_" + str _objpos, nil, true];
					missionNameSpace setVariable ["foundLoot" + str _objpos, nil, true];
				};
			};
			sleep 0.1;
			if !(isNil {missionNameSpace getVariable ("foundLoot" + str _objpos)}) then {
				player action ["Gear", (missionNameSpace getVariable ("foundLoot" + str _objpos))];
			} else {
				titleText [selectRandom rvg_noLootString, "PLAIN DOWN"];
			};
		};
	},
	{},
	[],
	1.5,
	100,
	false,
	false
];

player setVariable ["rvg_lootSearchAction", fnc_lootSearchAction call BIS_fnc_holdActionAdd];
