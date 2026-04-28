params["_location"];
2 fadeSound 0;
switch (_location) do
{
	case "greenzone":
	{

		
		titleText ["Travelling to the Green Zone...", "BLACK", -2];
		sleep 4;
		_randomSpawn = selectRandom [eastSpawn_1,eastSpawn_2,eastSpawn_3,eastSpawn_4,eastSpawn_5,eastSpawn_6,eastSpawn_7,eastSpawn_8,eastSpawn_9];
		player setPosATL getPosATL _randomSpawn;
		sleep 1;
		titleText ["Travelling to the Green Zone...", "BLACK IN", -2];
		player setVariable ["Zone","greenzone"];
	};
	case "bluezone":
	{
		titleText ["Travelling to the Blue Zone...", "BLACK", -2];
		sleep 4;
		_randomSpawn = selectRandom [BluzoneSpawn_1,BluzoneSpawn_2,BluzoneSpawn_3,BluzoneSpawn_4,BluzoneSpawn_5,BluzoneSpawn_6];
		player setPosATL getPosATL _randomSpawn;
		sleep 1;
		titleText ["Travelling to the Blue Zone...", "BLACK IN", -2];
		player setVariable ["Zone","bluezone"];
	};
	case "purplezone":
	{
		titleText ["Travelling to the Purple Zone...", "BLACK", -2];
		sleep 4;
		_randomSpawn = selectRandom [BluzoneSpawn_7,BluzoneSpawn_8,BluzoneSpawn_9,BluzoneSpawn_10,BluzoneSpawn_11,BluzoneSpawn_12,BluzoneSpawn_13,BluzoneSpawn_14,BluzoneSpawn_15];
		player setPosATL getPosATL _randomSpawn;
		sleep 1;
		titleText ["Travelling to the Purple Zone...", "BLACK IN", -2];
		player setVariable ["Zone","purplezone"];
	};
	case "redzone":
	{
   		titleText ["Travelling to the Red Zone...", "BLACK", -3];
		sleep 4;
		_randomSpawn = selectRandom [eastSpawn_11,eastSpawn_12,eastSpawn_13,eastSpawn_14,eastSpawn_15,eastSpawn_16,eastSpawn_17,eastSpawn_18,eastSpawn_10];
		player setPosATL getPosATL _randomSpawn;
		sleep 1;
		titleText ["Travelling to the Red Zone...", "BLACK IN", -2];
		player setVariable ["Zone","redzone"];
	};
	case "yellowzone":
	{
		titleText ["Travelling to the Yellow Zone...", "BLACK", -2];
		sleep 4;
		_randomSpawn = selectRandom [eastSpawn_19,eastSpawn_20,eastSpawn_21,eastSpawn_22,eastSpawn_23,eastSpawn_24,eastSpawn_25,eastSpawn_26,eastSpawn_27];
		player setPosATL getPosATL _randomSpawn;
		sleep 1;
		titleText ["Travelling to the Yellow Zone...", "BLACK IN", -2];
		player setVariable ["Zone","yellowzone"];
	};
	case "orangezone":
	{
		titleText ["Travelling to the Orange Zone...", "BLACK", -2];
		sleep 4;
		_randomSpawn = selectRandom [BluzoneSpawn_16,BluzoneSpawn_17,BluzoneSpawn_18,BluzoneSpawn_19,BluzoneSpawn_20,BluzoneSpawn_21,BluzoneSpawn_22];
		player setPosATL getPosATL _randomSpawn;
		sleep 1;
		titleText ["Travelling to the Orange Zone...", "BLACK IN", -2];
		player setVariable ["Zone","orangezone"];
	};
	case "blackzone":
	{
		titleText ["Travelling to the Black Zone...", "BLACK", -2];
		sleep 4;
		_randomSpawn = selectRandom [eastSpawn_28,eastSpawn_29,eastSpawn_30,eastSpawn_31,eastSpawn_32,eastSpawn_33,eastSpawn_34,eastSpawn_35];
		player setPosATL getPosATL _randomSpawn;
		sleep 1;
		titleText ["Travelling to the Black Zone...", "BLACK IN", -2];
		player setVariable ["Zone","blackzone"];
	};
	case "arena":
	{
		titleText ["Travelling to the Arena...", "BLACK", -2];
		sleep 4;
		if("task_destroy_russian_artillery" call BIS_fnc_taskState == "ASSIGNED" or "task_destroy_russian_artillery" call BIS_fnc_taskState == "CREATED" or "task_destroy_russian_artillery" call BIS_fnc_taskState == "AUTOASSIGNED") then
		{
			player setPosASL [22159.9,20813.3,49.7541];
		}
		else
		{
			_randomSpawn = selectRandom [ArenaSpawn_1,ArenaSpawn_2,ArenaSpawn_3,ArenaSpawn_4,ArenaSpawn_5,ArenaSpawn_6,ArenaSpawn_7,ArenaSpawn_8,ArenaSpawn_9];
			player setPosATL getPosATL _randomSpawn;
		};
		sleep 1;
		titleText ["Travelling to the Arena...", "BLACK IN", -2];
		player setVariable ["Zone","arena"];
	};
};
[player,player getVariable "Faction"] execVM "functions\Saving and loading\fnc_loadFactions.sqf";
2 fadeSound 1;

//