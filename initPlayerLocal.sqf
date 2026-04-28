
if(!hasInterface) exitWith {}; // If headless then exit
[] execVM "HG\Setup\fn_clientInitialization.sqf";

params ["_player", "_didJIP"];

["InitializePlayer",[_player,true]]call BIS_fnc_dynamicGroups;


_player setVariable ["ScavsOfAltis",0];
_player setVariable ["ACP",0];
_player setVariable ["FIA",0];

_player setVariable ["MoneyGain", 200];

_player setVariable ["XP",0];
_player setVariable ["SpeedPerk",0];
_player setVariable ["PerkPoints",0];
_player setVariable ["stealthPerk",0];
_player setVariable ["IntimidationPerk",0];
_player setVariable ["Speed",1];
_player setVariable ["SurvivorPerk",0];
_player setVariable ["CharismaPerk",0];
_player setVariable ["StrengthPerk",0];

_player setUnitTrait ["Medic", true];
_player setVariable ["tasks_completed",0];
_player setVariable ["Zone",""];
_player setVariable ["InsuranceWeapon",""];
_player setVariable ["InsuranceMagazine",""];
_player setVariable ["InsuranceHeadgear",""];
_player setVariable ["InsuranceBackpack",""];
_player setVariable ["InsuranceVest",""];
_player setVariable ["Insurance",false];
_player setVariable ["PlayerAimCoef",1.2];
_player setVariable ["MoneyGainKills",200];
_player setVariable ["Faction",west];

if (isClass(configFile >> "CfgPatches" >> "ace_main")) then
{
	_player setvariable ["ACE_isUnconscious", false];
};
private _playerVars = profileNamespace getVariable ["EFA_A_XP", ""];

if !(_playerVars isEqualTo "") then
{
    sleep 0.3;
    [_player] execVM "functions\Saving and loading\fnc_loadVariables.sqf";
};

fnc_randomEquip = compile preprocessFile "functions\fnc_randomEquip.sqf";
[_player,true] call fnc_randomEquip;
sleep 0.3;

private _playerLoadout = profileNamespace getVariable ["EFA_A_Loadout",""];
if !(_playerLoadout isEqualTo "") then
{
    _loadout = profileNamespace getVariable ["EFA_A_Loadout",nil];
    _player setUnitLoadout _loadout;
}
else
{
    titleText ["Game loaded!", "BLACK IN", 3, true, true];
    2 fadesound 1;
    2 fademusic 1;
};
sleep 5.5;
if(_player inArea "homeBaseMarker" and side _player != west) exitWith 
{
    [player,west] execVM "functions\Saving and loading\fnc_loadFactions.sqf";
};