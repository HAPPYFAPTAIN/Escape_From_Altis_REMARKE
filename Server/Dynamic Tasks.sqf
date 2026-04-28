while {true} do
{
	sleep floor random [1800, 2400, 2800];
	execVM "functions\fnc_events.sqf";
};