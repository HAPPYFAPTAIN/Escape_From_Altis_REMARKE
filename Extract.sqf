_this select 0 addaction["<t size='2' font='EtelkaMonospacePro'>[ Extract ]",
{
	params ["_target", "_caller", "_actionId", "_arguments"];

	_target engineOn true;

	titleText ["<t size='2' font='EtelkaMonospacePro'>Extracting in 5...</t>", "PLAIN DOWN",-3, true, true];
	sleep 1;
	titleText ["<t size='2' font='EtelkaMonospacePro'>Extracting in 4...</t>", "PLAIN DOWN",-3, true, true];
	sleep 1;
	titleText ["<t size='2' font='EtelkaMonospacePro'>Extracting in 3...</t>", "PLAIN DOWN",-3, true, true];
	sleep 1;
	titleText ["<t size='2' font='EtelkaMonospacePro'>Extracting in 2...</t>", "PLAIN DOWN",-3, true, true];
	sleep 1;
	titleText ["<t size='2' font='EtelkaMonospacePro'>Extracting in 1...</t>", "PLAIN DOWN",-3, true, true];
	sleep 1;
	2 fadeSound 0;
	titleText ["<t size='2' font='EtelkaMonospacePro'>Returning to base...</t>", "BLACK", -3, true, true];

	sleep 2;

	_Home = _caller getvariable "Room";
	_caller setPosATL getPosATL _Home;

	_target engineOn false;
	sleep 5;
	3 fadeSound 1;
	titleText ["<t size='2' font='EtelkaMonospacePro'>Returning to base...</t>", "BLACK IN", -3, true, true];

	if (isClass(configFile >> "CfgPatches" >> "ace_main")) then
	{
		[ _caller ] call ACE_medical_treatment_fnc_fullHealLocal;
	}
	else
	{
		_caller setdamage 0;
	};
	switch(player getVariable "Faction") do
	{
		case east:
		{
			_group = creategroup [west,true];
			_init = "joinGroup_1 = this;";
			_skill = 0.5;
			_rank = "PRIVATE";
			_spawn = [0,0,0];
			"B_Soldier_F" createUnit [_spawn,_group,_init,_skill,_rank];
			sleep 0.1;
			[_caller] joinSilent joinGroup_1;
			sleep 0.1;
			deleteVehicle joinGroup_1;
		};
		case resistance:
		{
			_group = creategroup [west,true];
			_init = "joinGroup_1 = this;";
			_skill = 0.5;
			_rank = "PRIVATE";
			_spawn = [0,0,0];
			"B_Soldier_F" createUnit [_spawn,_group,_init,_skill,_rank];
			sleep 0.1;
			[_caller] joinSilent joinGroup_1;
			sleep 0.1;
			deleteVehicle joinGroup_1;
		};
	};
	sleep 4;
	_caller setVariable ["Zone",""];

},[],1,false,true,"","_this distance _target < 9"];
