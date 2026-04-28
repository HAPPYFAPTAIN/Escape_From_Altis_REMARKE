params["_laptop"];
_laptop setVariable["ScavSettings","closed"];
_laptop addaction["<t size='1.5'>| Scav settings |</t>",
{
	params["_target","_caller"];
	if(_target getVariable "ScavSettings" == "open") then
	{
		removeallactions _target;
		[_target] execvm "HubLaptop.sqf";
		_target setVariable["ScavSettings","closed"];

	}
	else
	{
		_target setVariable["ScavSettings","open"];
		_target addaction["|>  -Low Scav Spawns-",
		{
			ScavSquadSpawn = selectrandom[[1,2],[1,2,3],[1,2,3,4]];
			ScavSoloSpawn = selectrandom[[1,2,3],[1,2,3,4],[1,2,3,4,5]];
			randomSleepScav = random [23, 35, 60];
			scavMax = 75;
			scavPerZone = 30;
		},[],1,false,true,"","_this distance _target < 6"];
		_target addaction["|>  -Medium Scav Spawns-",
		{
			ScavSquadSpawn = selectrandom[[1,2,3],[1,2,3,4],[1,2,3,4,5]];
			ScavSoloSpawn = selectrandom[[1,2,3,4],[1,2,3,4,5],[1,2,3,4,5,6]];
			randomSleepScav = random [7, 14, 18];
			scavMax = 85;
			scavPerZone = 40;
		},[],1,false,true,"","_this distance _target < 6"];

		_target addaction["|>  -High Scav Spawns-",
		{
			ScavSquadSpawn = selectrandom[[1,2,3,4],[1,2,3,4,5],[1,2,3,4,5,6]];
			ScavSoloSpawn = selectrandom[[1,2,3,4,5],[1,2,3,4,5,6],[1,2,3,4,5,6,7]];
			randomSleepScav = random [3, 5, 8];
			scavMax = 95;
			scavPerZone = 50;
		},[],1,false,true,"","_this distance _target < 6"];
    };
},[],1,false,true,"","_this distance _target < 6"];
