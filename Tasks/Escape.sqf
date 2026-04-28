removeAllActions EscapeGuy;


if(player getVariable "HG_Cash" < 75000) exitWith{hint "You do not have enough money to escape."};
_oldCash = player getVariable ["HG_Cash",0];
player setVariable ["HG_Cash",_oldCash - 75000];
profileNamespace setVariable ["EFA_A_Escape",true];
{
    if(getMarkerType _x == "rectangle") then
    {
        deleteMarker _x;
    };
    if(getMarkerType _x == "hd_start") then
    {
        _x setMarkerAlpha 1;
    };
    if(getMarkerType _x == "mil_box") then
    {
        _x setMarkerAlpha 1;
    };

    if(getMarkerType _x == "mil_arrow") then
    {
        _x setMarkerAlpha 1;
    };
} foreach allMapMarkers;

_boats = [boatExtract_1,boatExtract_2,boatExtract_3,boatExtract_4,heliExtract_1,heliExtract_2];
{
    _x enableSimulationGlobal true;
    _x hideObjectGlobal false;
    [
    	_x,
    	"Escape",
    	"\a3\Missions_F_Orange\Data\Img\Showcase_LawsOfWar\action_exit_CA.paa",
    	"\a3\Missions_F_Orange\Data\Img\Showcase_LawsOfWar\action_exit_CA.paa",
    	"_this distance _target < 7",
    	"_caller distance _target < 7",
    	{
    		params ["_target", "_caller", "_actionId", "_arguments"];
    	},
    	{},
    	{
    		params ["_target", "_caller", "_actionId", "_arguments"];
            titleText ["You have escaped.", "BLACK", 3];
            2 fadesound 0;
            2 fademusic 0;
            sleep 3;
            2 fademusic 1;
            playMusic "";
            playMusic "";
            profileNamespace setVariable ["EFA_A_Escape",false];
            private _music = selectRandom["CUP_A2_Badlands","CUP_A2_Ghost_Waltz","CUP_A2_Chernarussian_Anthem","CUP_A2PMC_Ghosttown"];
            playMusic _music;
            execVM "functions\Saving and loading\fnc_wipeSave.sqf";
            uisleep 25;
            2 fademusic 0;
            uisleep 3;
            endMission "END6";
    	},
    	{
    		params ["_target", "_caller", "_actionId", "_arguments"];
    	},
    	[],
    	3,
    	999,
    	false,
    	false
    ] remoteExec ["BIS_fnc_holdActionAdd", 0, _x];

} foreach _boats;

Escape = true;
publicVariable "Escape";
1 fadeMusic 0;
sleep 1;
playMusic "LeadTrack01_F_6th_Anniversary_Remix";
1 fadeMusic 1;

_invisibleWalls = Barracks1 nearObjects ["Wall_F",20];
{
    deleteVehicle _x;
} foreach _invisibleWalls;

while{Escape} do
{
    sleep 20;
    Zone = 1;
};
