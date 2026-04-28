
params ["_newUnit", "_oldUnit", "_respawn", "_respawnDelay"];

if(_oldUnit getVariable "tasks_completed" == 13) then
{
	_newUnit setPos [21176.7,18910.9,0.00153351]; 
	[_newUnit] call efa_fnc_equip;
}
else
{
	_Home = _oldUnit getvariable "Room";
	_newUnit setPosATL getPosATL _Home;
};

_newUnit setCaptive 0;

_newUnit setVariable ["ZombiesKilled",0];

_newUnit setVariable ["ScavsOfAltis",_oldUnit getvariable "ScavsOfAltis"];
_newUnit setVariable ["ACP",_oldUnit getvariable "ACP"];
_newUnit setVariable ["FIA",_oldUnit getvariable "FIA"];

_newUnit setVariable ["MoneyGain", _oldUnit getvariable "MoneyGain"];
_newUnit setVariable ["MoneyGainKills", _oldUnit getvariable "MoneyGain"];

_newUnit setVariable ["Speed",_oldUnit getvariable "Speed"];
_newUnit setVariable ["HG_Cash",_oldUnit getvariable "HG_Cash"];
_newUnit setVariable ["XP",_oldUnit getvariable "XP"];
_newUnit setVariable ["SpeedPerk",_oldUnit getvariable "SpeedPerk"];
_newUnit setVariable ["PerkPoints",_oldUnit getvariable "PerkPoints"];
_newUnit setVariable ["stealthPerk",_oldUnit getvariable "stealthPerk"];
_newUnit setVariable ["IntimidationPerk",_oldUnit getvariable "IntimidationPerk"];
_newUnit setVariable ["SurvivorPerk",_oldUnit getvariable "SurvivorPerk"];
_newUnit setVariable ["CharismaPerk",_oldUnit getvariable "CharismaPerk"];
_newUnit setVariable ["StrengthPerk",_oldUnit getvariable "StrengthPerk"];
_newUnit setvariable ["Room", _oldUnit getvariable "Room"];

[_newUnit,true] call compile preProcessFile "functions\fnc_randomEquip.sqf";

_newUnit enableFatigue false;
_newUnit enableStamina false;


if(player getVariable ["Insurance",false]) then
{
	if(player getVariable ["InsuranceBackpack",""] != "") then
	{
		_InsuranceBackpack = player getVariable ["InsuranceBackpack",""];
		removeBackpack _newUnit;
		_newUnit addbackpack _InsuranceBackpack;
		player setVariable ["InsuranceBackpack",""];
	};

	if(player getVariable ["InsuranceVest",""] != "") then
	{
		_InsuranceVest = player getVariable ["InsuranceVest",""];
		removeVest _newUnit;
		_newUnit addVest _InsuranceVest;
		player setVariable ["InsuranceVest",""];
	};

	if(player getVariable ["InsuranceHeadgear",""] != "") then
	{
		_InsuranceHeadgear = player getVariable ["InsuranceHeadgear",""];
		removeHeadgear _newUnit;
		_newUnit addHeadgear _InsuranceHeadgear;
		player setVariable ["InsuranceHeadgear",""];
	};
	if(player getVariable ["InsuranceWeapon",""] != "") then
	{
		_InsuranceWeapon = player getVariable ["InsuranceWeapon",""];
		_InsuranceMagazine = player getVariable ["InsuranceMagazine",""];

		_newUnit removeweapon primaryWeapon _newUnit;
		_newUnit addweapon _InsuranceWeapon;
		_newUnit addMagazine _InsuranceMagazine;
		reload _newUnit;
		_newUnit selectWeapon _InsuranceWeapon;
		player setVariable ["InsuranceWeapon",""];
		player setVariable ["InsuranceMagazine",""];

	};
	sleep 0.2;
	player setVariable ["Insurance",false];

};

if(player getVariable ["Insurance",false]) then
{
	hint "Your gear is no longer insured";
	player setVariable ["Insurance",false];
	player setVariable ["InsuranceWeapon",""];
	player setVariable ["InsuranceMagazine",""];
	player setVariable ["InsuranceHeadgear",""];
	player setVariable ["InsuranceBackpack",""];
	player setVariable ["InsuranceVest",""];
};

_newUnitSpeedSet = _oldUnit getvariable "Speed";
_newUnit setAnimSpeedCoef _newUnitSpeedSet;

if(_oldUnit inArea "homeBaseMarker") then {deleteVehicle _oldUnit};

1 fadesound 1;
1 fademusic 0.5;

[player,west] execVM "functions\Saving and loading\fnc_loadFactions.sqf";
