params ["_fromBase","_caller"];

if(_caller getVariable "FIA" == 1) then
{
    if(_fromBase) then
    {
        2 fadeSound 0;
        titleText ["<t size='2' font='EtelkaMonospacePro'>Travelling to FIA Base...</t>", "BLACK", -3, true, true];

        sleep 2;
        _caller setPos [5444.76,17922.3,0];

        sleep 5;
        3 fadeSound 1;
        titleText ["<t size='2' font='EtelkaMonospacePro'>Travelling to FIA Base...</t>", "BLACK IN", -3, true, true];
        [player,player getVariable "Faction"] execVM "functions\Saving and loading\fnc_loadFactions.sqf";
    };

    if(_caller inArea "inArea_FIA" and _fromBase == false) then
    {
        2 fadeSound 0;
        titleText ["<t size='2' font='EtelkaMonospacePro'>Returning to base...</t>", "BLACK", -3, true, true];

        sleep 2;

        _Home = _caller getvariable "Room";
        _caller setPosATL getPosATL _Home;

        sleep 5;
        3 fadeSound 1;
        titleText ["<t size='2' font='EtelkaMonospacePro'>Returning to base...</t>", "BLACK IN", -3, true, true];
        [player,west] execVM "functions\Saving and loading\fnc_loadFactions.sqf";
    };
};

if(_caller getVariable ["ScavsOfAltis",0] == 1) then
{
    if(_fromBase) then
    {
        2 fadeSound 0;
        titleText ["<t size='2' font='EtelkaMonospacePro'>Travelling to scav base...</t>", "BLACK", -3, true, true];

        sleep 2;
        _caller setPos [22758.9,13579.1,0];

        sleep 5;
        3 fadeSound 1;
        titleText ["<t size='2' font='EtelkaMonospacePro'>Travelling to scav base...</t>", "BLACK IN", -3, true, true];
        [player,player getVariable "Faction"] execVM "functions\Saving and loading\fnc_loadFactions.sqf";
    };

    if(_caller inArea "inArea_SOA" and _fromBase == false) then
    {
        2 fadeSound 0;
        titleText ["<t size='2' font='EtelkaMonospacePro'>Returning to base...</t>", "BLACK", -3, true, true];

        sleep 2;

        _Home = _caller getvariable "Room";
        _caller setPosATL getPosATL _Home;

        sleep 5;
        3 fadeSound 1;
        titleText ["<t size='2' font='EtelkaMonospacePro'>Returning to base...</t>", "BLACK IN", -3, true, true];
        [player,west] execVM "functions\Saving and loading\fnc_loadFactions.sqf";
    };
};

if(_caller getVariable ["ACP",0] == 1) then
{
    if(_fromBase) then
    {
        2 fadeSound 0;
        titleText ["<t size='2' font='EtelkaMonospacePro'>Travelling to ACP Base...</t>", "BLACK", -3, true, true];

        sleep 2;
        _caller setPos [16005.2,20589.5,0];

        sleep 5;
        3 fadeSound 1;
        titleText ["<t size='2' font='EtelkaMonospacePro'>Travelling to ACP Base...</t>", "BLACK IN", -3, true, true];
        [player,player getVariable "Faction"] execVM "functions\Saving and loading\fnc_loadFactions.sqf";
    };

    if(_caller inArea "inArea_SOA" and _fromBase == false) then
    {
        2 fadeSound 0;
        titleText ["<t size='2' font='EtelkaMonospacePro'>Returning to base...</t>", "BLACK", -3, true, true];

        sleep 2;

        _Home = _caller getvariable "Room";
        _caller setPosATL getPosATL _Home;

        sleep 5;
        3 fadeSound 1;
        titleText ["<t size='2' font='EtelkaMonospacePro'>Returning to base...</t>", "BLACK IN", -3, true, true];
        [player,west] execVM "functions\Saving and loading\fnc_loadFactions.sqf";
    };
};
player setVariable ["Zone",""];