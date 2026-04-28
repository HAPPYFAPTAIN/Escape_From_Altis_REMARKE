_laptop = _this select 0;
_caller = _this select 1;
_laptop setVariable["LoadoutShop","closed"];
_laptop setVariable["ScavSettings","closed"];
_laptop addaction["[Regroup]","Insertion\Regroup.sqf",[],1,false,true,"","_this distance _target < 5 and count units group _this > 1 and _this distance leader group _this > 50"];
_laptop addaction["<t color='#00cc00'>Enter The Green Zone [Easy]</t>",{["greenzone"] execVM "Insertion\Insertion.sqf"},[],3,false,true,"","_this distance _target < 5"];
_laptop addaction["<t color='#eaff00'>Enter The Yellow Zone [Easy]</t>",{["yellowzone"] execVM "Insertion\Insertion.sqf"},[],3,false,true,"","_this distance _target < 5"];
_laptop addaction["<t color='#ff6200'>Enter The Orange Zone [Easy]</t>",{["orangezone"] execVM "Insertion\Insertion.sqf"},[],3,false,true,"","_this distance _target < 5"];

_laptop addaction["<t color='#800080'>Enter The Purple Zone [Regular]</t>",{["purplezone"] execVM "Insertion\Insertion.sqf"},[],3,false,true,"","_this distance _target < 5 and _this getVariable 'Level' >= 3"];
_laptop addaction["<t color='#0033cc'>Enter The Blue Zone [Regular]</t>",{["bluezone"] execVM "Insertion\Insertion.sqf"},[],3,false,true,"","_this distance _target < 5 and _this getVariable 'Level' >= 3"];
_laptop addaction["<t color='#cc0000'>Enter The Red Zone [Hard]</t>",{["redzone"] execVM "Insertion\Insertion.sqf"},[],3,false,true,"","_this distance _target < 5 and _this getVariable 'Level' >= 5"];
_laptop addaction["<t color='#000000'>Enter The Black Zone [Hard]</t>",{["blackzone"] execVM "Insertion\Insertion.sqf"},[],3,false,true,"","_this distance _target < 5 and _this getVariable 'Level' >= 5"];
_laptop addaction["<t color='#e35475'>Enter The Arena [PvP]</t>",{["arena"] execVM "Insertion\Insertion.sqf"},[],3,false,true,"","_this distance _target < 5"];


_laptop addaction["<t color='#404040'>Enter The Purple Zone [Regular] (Requires level 3)</t>",{hint "You must be level 3 or higher to enter this zone.";},[],3,false,true,"","_this distance _target < 5 and _this getVariable 'Level' < 3"];
_laptop addaction["<t color='#404040'>Enter The Blue Zone [Regular] (Requires level 3)</t>",{hint "You must be level 3 or higher to enter this zone.";},[],3,false,true,"","_this distance _target < 5 and _this getVariable 'Level' < 3"];
_laptop addaction["<t color='#404040'>Enter The Red Zone [Hard] (Requires level 5)</t>",{hint "You must be level 5 or higher to enter this zone.";},[],3,false,true,"","_this distance _target < 5 and _this getVariable 'Level' < 5"];
_laptop addaction["<t color='#404040'>Enter The Black Zone [Hard] (Requires level 5)</t>",{hint "You must be level 5 or higher to enter this zone.";},[],3,false,true,"","_this distance _target < 5 and _this getVariable 'Level' < 5"];

_laptop addaction["<t size='1.5'>[ Begin Special Operation ]</t>",{[player getVariable "Faction"] execVM "Tasks\Destroy Emmision Device.sqf";},[],3,false,true,"","_this distance _target < 5 and _this getVariable 'tasks_completed' == 13"];

_laptop addaction["<t color='#00cc00'>[ -Travel to FIA base- ]</t>",{[true,player] execVM "Insertion\Faction Base.sqf";},[],3,false,true,"","_this distance _target < 5 and _this getVariable ['FIA',0] == 1"];
_laptop addaction["<t color='#0033cc'>[ -Travel to scav base- ]</t>",{[true,player] execVM "Insertion\Faction Base.sqf";},[],3,false,true,"","_this distance _target < 5 and _this getVariable ['ScavsOfAltis',0] == 1"];
_laptop addaction["<t color='#cc0000'>[ -Travel to ACP base- ]</t>",{[true,player] execVM "Insertion\Faction Base.sqf";},[],3,false,true,"","_this distance _target < 5 and _this getVariable ['ACP',0] == 1"];

_laptop addaction["<t size='1.2'>Save Game</t>",{[player] call compile preProcessFile "functions\Saving and loading\fnc_saveGame.sqf";},[],1,false,true,"","_this distance _target < 5"];
_laptop addaction["<t size='1.2'>Clear Game Save</t>",{call compile preProcessFile "functions\Saving and loading\fnc_wipeSave.sqf";},[],1,false,true,"","_this distance _target < 5"];

_laptop addAction["<img image='HG\UI\Icons\money.paa' size='1.5'/><t color='#FF0000'>"+(localize "STR_HG_TRADER")+"</t>",{_this call HG_fnc_dialogOnLoadTrader},"HG_DefaultTrader",0.2,false,false,"",'(alive player) && !dialog && player distance _target < 4'];
_laptop addAction["<img image='HG\UI\Icons\money.paa' size='1.5'/><t color='#FF0000'>"+(localize "STR_HG_ITEMS_SHOP")+"</t>",{_this call HG_fnc_dialogOnLoadItems},"HG_DefaultShop",0.2,false,false,"",'(alive player) && !dialog && player distance _target < 4'];
_laptop addAction["<img image='HG\UI\Icons\money.paa' size='1.5'/><t color='#FF0000'>"+(localize "STR_HG_GEAR_SHOP")+"</t>",{_this call HG_fnc_dialogOnLoadGear},"HG_DefaultShop",0.2,false,false,"",'(alive player) && !dialog && player distance _target < 4'];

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
			ScavSquadSpawn = selectrandom[[1],[1,2],[1,2,3]];
			ScavSoloSpawn = selectrandom[[1,2],[1,2,3],[1,2,3,4]];
			randomSleepScav = random [40, 75, 90];
			scavMax = 75;
			scavPerZone = 20;
			minScavDistance = 500;
			maxScavDistance = 750;
			publicVariable "minScavDistance";
			publicVariable "maxScavDistance";
			publicVariable "ScavSquadSpawn";
			publicVariable "ScavSoloSpawn";
			publicVariable "randomSleepScav";
			publicVariable "scavMax";
			publicVariable "scavPerZone";
		},[],2,false,true,"","_this distance _target < 6"];
		_target addaction["|>  -Medium Scav Spawns-",
		{
			ScavSquadSpawn = selectrandom[[1,2,3],[1,2,3,4],[1,2,3,4,5]];
			ScavSoloSpawn = selectrandom[[1,2,3,4],[1,2,3,4,5],[1,2,3,4,5,6]];
			randomSleepScav = random [7, 14, 18];
			scavMax = 85;
			scavPerZone = 30;
			minScavDistance = 300;
			maxScavDistance = 700;
			publicVariable "minScavDistance";
			publicVariable "maxScavDistance";
			publicVariable "ScavSquadSpawn";
			publicVariable "ScavSoloSpawn";
			publicVariable "randomSleepScav";
			publicVariable "scavMax";
			publicVariable "scavPerZone";
		},[],2,false,true,"","_this distance _target < 6"];

		_target addaction["|>  -High Scav Spawns-",
		{
			ScavSquadSpawn = selectrandom[[1,2,3,4],[1,2,3,4,5],[1,2,3,4,5,6]];
			ScavSoloSpawn = selectrandom[[1,2,3,4,5],[1,2,3,4,5,6],[1,2,3,4,5,6,7]];
			randomSleepScav = random [3, 5, 8];
			scavMax = 95;
			scavPerZone = 50;
			minScavDistance = 250;
			maxScavDistance = 450;
			publicVariable "minScavDistance";
			publicVariable "maxScavDistance";
			publicVariable "ScavSquadSpawn";
			publicVariable "ScavSoloSpawn";
			publicVariable "randomSleepScav";
			publicVariable "scavMax";
			publicVariable "scavPerZone";
		},[],2,false,true,"","_this distance _target < 6"];
		_target addaction["    ==== Scav Difficulty ====",{},[],2,false,true,"","_this distance _target < 6"];
		_target addaction["|>  Easy difficulty", { scavDifficulty = 0.3; publicVariable "scavDifficulty" },[],2,false,true,"","_this distance _target < 6"];
		_target addaction["|>  Normal difficulty", { scavDifficulty = 0.5; publicVariable "scavDifficulty" },[],2,false,true,"","_this distance _target < 6"];
		_target addaction["|>  Hard difficulty", { scavDifficulty = 0.8; publicVariable "scavDifficulty" },[],2,false,true,"","_this distance _target < 6"];
    };
},[],2,false,true,"","_this distance _target < 6 and _this getVariable['isAdmin',false]"];

_laptop addaction["<t size='1.5'>| Loadout shop |</t>",
{
	params["_target","_caller"];
	if(_target getVariable "LoadoutShop" == "open") then
	{
		removeallactions _target;
		[_target] execvm "HubLaptop.sqf";
		_target setVariable["LoadoutShop","closed"];

	}
	else
	{
		_target setVariable["LoadoutShop","open"];
		_target addaction["|>  Random loadout<t color='#fff700'> [$3500]</t>",
		{
			params["_target", "_caller"];
			if(_caller getvariable "HG_Cash" >= 3500) then
			{
				0 = [_caller] call efa_fnc_equip;
				_oldCash = _caller getVariable "HG_Cash";
				_caller setVariable ["HG_Cash",_oldCash - 3500];
				sleep 1;
				_caller additem "FirstAidKit";
				_caller addweapon "ItemMap";
			}
			else
			{
				hint"You do not have enough money to buy a random loadout.";
			};
		},[],1,false,true,"","_this distance _target < 6"];

		_player setVariable ["InsuranceWeapon",""];
		_player setVariable ["InsuranceMagazine",""];
		_player setVariable ["InsuranceHeadgear",""];
		_player setVariable ["InsuranceBackpack",""];
		_player setVariable ["InsuranceVest",""];
		_player setVariable ["Insurance",false];


		_target addaction["|>  Insure Primary Weapon<t color='#fff700'> [$7500]</t>",
		{
			if(player getvariable "HG_Cash" >= 7500 and player getVariable "InsuranceWeapon" == "") then
			{
				if(primaryWeapon player == "") exitWith {hint"You do not have a primary weapon."};
				_oldCash = player getVariable "HG_Cash";
				player setVariable ["HG_Cash",_oldCash - 7500];

				player setVariable ["InsuranceWeapon",primaryWeapon player];
				player setVariable ["InsuranceMagazine",primaryWeaponMagazine player select 0];
				hint "You have insured your weapon";
				player setVariable ["Insurance",true];
			}
			else
			{
				if(player getVariable "InsuranceWeapon" != "") then
				{
					hint"You already insured your weapon";
				}
				else
				{
					hint"You do not have enough money to insure your weapon.";
				};
			};
		},[],1,false,true,"","_this distance _target < 6"];



		_target addaction["|>  Insure Backpack<t color='#fff700'> [$5000]</t>",
		{
			if(player getvariable "HG_Cash" >= 5000 and player getVariable "InsuranceBackpack" == "") then
			{
				if(backpack player == "") exitWith {hint"You do not have a backpack."};
				_oldCash = player getVariable "HG_Cash";
				player setVariable ["HG_Cash",_oldCash - 5000];

				player setVariable ["InsuranceBackpack",backpack player];
				hint "You have insured your backpack";
				player setVariable ["Insurance",true];
			}
			else
			{
				if(player getVariable "InsuranceBackpack" != "") then
				{
					hint"You already insured your backpack";
				}
				else
				{
					hint"You do not have enough money to insure your backpack.";
				};
			};
		},[],1,false,true,"","_this distance _target < 6"];


		_target addaction["|>  Insure Vest<t color='#fff700'> [$6000]</t>",
		{
			if(player getvariable "HG_Cash" >= 6000 and player getVariable "InsuranceVest" == "") then
			{
				if(vest player == "") exitWith { hint"You do not have a vest." };
				_oldCash = player getVariable "HG_Cash";
				player setVariable ["HG_Cash",_oldCash - 6000];

				player setVariable ["InsuranceVest",vest player];
				hint "You have insured your vest";
				player setVariable ["Insurance",true];
			}
			else
			{
				if(player getVariable "InsuranceVest" != "") then
				{
					hint"You already insured your vest";
				}
				else
				{
					hint"You do not have enough money to insure your vest.";
				};
			};
		},[],1,false,true,"","_this distance _target < 6"];


		_target addaction["|>  Insure Headgear<t color='#fff700'> [$5000]</t>",
		{
			if(player getvariable "HG_Cash" >= 5000 and player getVariable "InsuranceHeadgear" == "") then
			{
				if(headgear player == "") exitWith { hint"You do not have headgear." };
				_oldCash = player getVariable "HG_Cash";
				player setVariable ["HG_Cash",_oldCash - 5000];

				player setVariable ["InsuranceHeadgear",headgear player];
				hint "You have insured your headgear.";
				player setVariable ["Insurance",true];
			}
			else
			{
				if(player getVariable "InsuranceHeadgear" != "") then
				{
					hint"You already insured your headgear";
				}
				else
				{
					hint"You do not have enough money to insure your headgear.";
				};
			};
		},[],1,false,true,"","_this distance _target < 6"];
	};
},[],1,false,true,"","_this distance _target < 6"];

if (isClass(configFile >> "CfgPatches" >> "ace_main")) then
{
	_this select 0 addaction["Disable ACE Unconscious",
	{
		if(player getVariable ["ACE_enableUnconscious",false]) then
		{
			player setvariable ["ACE_isUnconscious", false];
			hint "ACE Unconscious is now enabled";
			player setVariable ["ACE_enableUnconscious",true];
		}
		else
		{
			player setvariable ["ACE_isUnconscious", false];
			player setVariable ["ACE_enableUnconscious",false];
			hint "You have disabled ACE Unconscious.";
			while{player getVariable ["ACE_enableUnconscious",false]} do
			{
				sleep 10;
				if(player getvariable ["ACE_isUnconscious", false]) then {player setDamage 1};
			};
		};
	},[],0.1,false,true,"","_this distance _target < 5"];
};

