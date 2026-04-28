[] execVM "HG\Setup\fn_serverInitialization.sqf";
["Initialize"] call BIS_fnc_dynamicGroups;

Zombies = false;
Escape = false;
publicVariable "Escape";
publicVariable "Zombies";

ScavSquadSpawn = selectrandom[[1,2,3],[1,2,3,4],[1,2,3,4,5]];
ScavSoloSpawn = selectrandom[[1,2,3,4],[1,2,3,4,5],[1,2,3,4,5,6]];
randomSleepScav = random [7, 14, 18];
scavMax = 75;
scavPerZone = 36;
minScavDistance = 280;
maxScavDistance = 600;
scavDifficulty = 0.4;
publicVariable "minScavDistance";
publicVariable "maxScavDistance";
publicVariable "ScavSquadSpawn";
publicVariable "ScavSoloSpawn";
publicVariable "randomSleepScav";
publicVariable "scavMax";
publicVariable "scavPerZone";
publicVariable "scavDifficulty";

if(profileNamespace getVariable ["EFA_A_Escape",nil]) then
{
    execVM "Tasks\Escape.sqf";
};

sleep 6;

_date = profileNamespace getVariable "EFA_A_Date";
setDate _date;

execVM "ScavRespawn.sqf";
execVM "functions\fnc_scavLoot.sqf";
execVM "Server\Emmisions.sqf";
execVM "Server\Dynamic Tasks.sqf";