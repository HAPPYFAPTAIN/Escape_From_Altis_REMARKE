params ["_oldUnit", "_killer", "_respawn", "_respawnDelay"];

	0.1 fadesound 0;


BNRG_fnc_setRating = {
   _setRating = _this select 0;
   _unit = _this select 1;
   _getRating = rating _unit;
   _addVal = _setRating - _getRating;
   _unit addRating _addVal;
};

BIS_DeathBlur ppEffectAdjust [0.0];
BIS_DeathBlur ppEffectCommit 0.0;

if(MultiplayerSettings == 0) then
{

	titleText ["<t size='2' font='EtelkaNarrowMediumPro'>You are dead.</t>", "BLACK FADED", 3, true, true];


	"B_Survivor_F" createUnit [position respawnHome_3, group player, "newUnit = this"];

	selectPlayer newUnit;

	newUnit disableAi "MOVE";

	[newUnit] call fnc_randomEquip;
	newUnit setUnitTrait ["Medic", true];

	_speed = player getvariable "Speed";
	player setAnimSpeedCoef _speed;

	newUnit enablefatigue false;
	player enablefatigue false;

	BIS_DeathBlur ppEffectAdjust [0.0];
	BIS_DeathBlur ppEffectCommit 0.0;

	_NewUnitName = name _oldunit;
	newUnit setName _NewUnitName;

	_money = _oldUnit getVariable "HG_Cash";


	player setVariable ["ZombiesKilled",_oldUnit getvariable "ZombiesKilled"];

	player setVariable ["FIA",_oldUnit getvariable "FIA"];
	player setVariable ["ACP",_oldUnit getvariable "ACP"];
	player setVariable ["ScavsOfAltis",_oldUnit getvariable "ScavsOfAltis"];

	player setVariable ["MoneyGain", _oldUnit getvariable "MoneyGain"];

	player setVariable ["Speed",_oldUnit getvariable "Speed"];
	player setVariable ["XP",_oldUnit getvariable "XP"];

	player setVariable ["HG_Cash",_oldUnit getvariable "HG_Cash"];

	player setVariable ["SpeedPerk",_oldUnit getvariable "SpeedPerk"];
	player setVariable ["PerkPoints",_oldUnit getvariable "PerkPoints"];
	player setVariable ["stealthPerk",_oldUnit getvariable "stealthPerk"];
	player setVariable ["IntimidationPerk",_oldUnit getvariable "IntimidationPerk"];
	player setVariable ["SurvivorPerk",_oldUnit getvariable "SurvivorPerk"];
	player setVariable ["CharismaPerk",_oldUnit getvariable "CharismaPerk"];
	player setVariable ["StrengthPerk",_oldUnit getvariable "StrengthPerk"];

	player setVariable ["damageRate",_oldUnit getvariable "damageRate"];
	player setVariable ["NormalSleepTime",_oldUnit getvariable "NormalSleepTime"];
	player setvariable ["Room", _oldUnit getvariable "Room"];

	[_newUnit] execVM "functions\Saving and loading\fnc_loadFactions.sqf";

	if(player getvariable "SurvivorPerk" >= 1) then
	{
		if(player getVariable "SurvivorPerk" >= 1) then
		{
			player addheadgear "CUP_H_USA_Cap_MARSOC_DEF";
		};

		if(player getVariable "SurvivorPerk" >= 2) then
		{
			player addbackpack "rhs_sidor";
		};

		if(player getVariable "SurvivorPerk" >= 3) then
		{
			removeVest player;
			player addvest "V_Press_F";
		};

		if(player getVariable "SurvivorPerk" >= 4) then
		{
			player addweapon "CUP_srifle_Remington700";
			player addmagazine "CUP_6Rnd_762x51_R700";
			reload player;
			player selectWeapon "CUP_srifle_Remington700";
		};
		if(player getVariable "SurvivorPerk" >= 5) then
		{
			player addheadgear "CUP_H_CDF_H_PASGT_UN";
		};

		if(player getVariable "SurvivorPerk" == 6) then
		{
			player removeweapon primaryWeapon player;
			player addweapon "CUP_arifle_FNFAL5061_wooden";
			player addmagazine "CUP_20Rnd_762x51_FNFAL_M";
			player removeitem "CUP_6Rnd_762x51_R700";
			reload player;
			player selectWeapon "CUP_arifle_FNFAL5061_wooden";
		};
	};

	sleep 5;
	titleText ["<t size='2' font='EtelkaNarrowMediumPro'>You are dead.</t>", "BLACK IN", 3, true, true];
	[player] join grpnull;

	1 fadesound 1;
	1 fademusic 0.5;

	execvm "Credits.sqf";
	removeAllActions player;
	call rvg_lootAction;

	_playerSpeedSet = _oldUnit getvariable "Speed";
	player setAnimSpeedCoef _playerSpeedSet;


};

	BIS_DeathBlur ppEffectAdjust [0.0];
	BIS_DeathBlur ppEffectCommit 0.0;

if(isMultiplayer or isDedicated) then
{
	1 fadesound 0;
	sleep 0.5;
	titleText ["<t size='2' font='EtelkaNarrowMediumPro'>You are dead.</t>", "BLACK", 1, true, true];

	sleep 7.5;

	titleText ["<t size='2' font='EtelkaNarrowMediumPro'>You are dead.</t>", "BLACK IN", 3, true, true];
	1 fadesound 1;

};

if(count allplayers == 1) then
{
	_marker1 = createMarker ["DeathPos", position _oldUnit];
	"DeathPos" setMarkerType "MrkrBanditcamp";
	"DeathPos" setMarkerText "Your death position";
	"DeathPos" setMarkerSize [0.5, 0.5];
	"DeathPos" setMarkerPos position _oldUnit;
	waituntil{player distance _oldUnit < 10 or cursorobject == _oldUnit};
	"DeathPos" setMarkerText "";
	"DeathPos" setMarkerSize [0, 0];
};
