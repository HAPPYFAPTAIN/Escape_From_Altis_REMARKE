while{true} do
{
	{
		if(_x inArea "inArea_FIA" or _x inArea "inArea_SOA" or _x inArea "inArea_ACP" or _x inArea "homeBaseMarker" or _x inArea "exclusionZone_1") exitWith {};
		if(count allunits <= scavMax) then
		{
			sleep randomSleepScav;
			_nearTargets = nearestObjects [_x, ["Man"], 1000];
			if(Zone == 0 or count allunits > scavMax or count _nearTargets > scavPerZone) exitWith {};
			_type = "CUP_O_RU_Survivor_MSV_VSR93";
			_init = "scav_1 = this;";
			_rank = "PRIVATE";
			_pos = position _x;
			{
				_group = creategroup selectrandom[east,resistance,civilian,civilian];
				_spawn = [_pos, minScavDistance, maxScavDistance] call BIS_fnc_findSafePos;
				if(Zone == 0 or count allunits > scavMax or count _nearTargets > scavPerZone) exitWith {};
				_type createUnit [_spawn,_group,_init,scavDifficulty,_rank];
				[scav_1] join grpnull;

				0 = [scav_1] call efa_fnc_equip;

				[group scav_1, _pos, 600] call BIS_fnc_taskPatrol;

				scav_1 setBehaviour "AWARE";
				scav_1 setSpeedMode "FULL";
				scav_1 addRating -100000;

			} foreach ScavSoloSpawn;

			_type = "CUP_O_RU_Survivor_MSV_VSR93";
			sleep randomSleepScav;
			_createRandomGroup = selectrandom[east,resistance,west];
			_group = creategroup _createRandomGroup;
			_init = "scavINFDOR_1 = this;";
			_rank = "PRIVATE";
			_spawn = [getPos _x, minScavDistance, maxScavDistance] call BIS_fnc_findSafePos;
			if(selectRandom[1,2,3,4,5,6,7,8,9,10] > 2) then
			{
				{
					_type createUnit [_spawn,_group,_init,scavDifficulty,_rank];
					0 = [scavINFDOR_1] call efa_fnc_equip;
				} foreach ScavSquadSpawn;
				[group scavINFDOR_1, getPos _x, 500] call BIS_fnc_taskPatrol;
				scavINFDOR_1 setBehaviour "AWARE";
				scavINFDOR_1 setSpeedMode "FULL";
			}
			else
			{
				"CUP_O_RU_Survivor_MSV_VSR93" createUnit [_spawn,_group,"FactionScav_1 = this;",1,"PRIVATE"];
				"CUP_O_RU_Survivor_MSV_VSR93" createUnit [FactionScav_1,group FactionScav_1,"FactionScav_2 = this;",1,"PRIVATE"];
				"CUP_O_RU_Survivor_MSV_VSR93" createUnit [FactionScav_1,group FactionScav_1,"FactionScav_3 = this;",1,"PRIVATE"];
				"CUP_O_RU_Survivor_MSV_VSR93" createUnit [FactionScav_1,group FactionScav_1,"FactionScav_4 = this;",1,"PRIVATE"];
				[group FactionScav_1, getPos FactionScav_1, 600] call BIS_fnc_taskPatrol;
				scavINFDOR_1 setBehaviour "AWARE";
				scavINFDOR_1 setSpeedMode "NORMAL";
				[FactionScav_1,_createRandomGroup,false] execVM "functions\fnc_efa_faction_equip.sqf";
			};
		};
	} foreach allPlayers;
};
