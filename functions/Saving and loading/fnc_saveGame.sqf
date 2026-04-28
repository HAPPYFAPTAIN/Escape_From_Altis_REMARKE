params ["_player"];
[_player] execVM "functions\Saving and loading\fnc_saveVariables.sqf";
sleep 6.5;
[_player] execVM "functions\Saving and loading\fnc_saveCrate.sqf";
