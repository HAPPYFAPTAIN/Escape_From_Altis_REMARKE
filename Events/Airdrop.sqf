

GF_ALA_Systemchat_info					= false;
GF_ALA_Hintsilent_info					= false;
GF_ALA_diag_log_info					= false;
GF_ALA_Debug 							= false;


GF_ALA_next_drop_in_sec    				= 10;
GF_ALA_height_of_drop      				= 1400;

GF_ALA_Number							= 1;		//	Number of the Airdrops
GF_ALA_Number_random					= 1;		//	+ random 5 Airdrops

GF_ALA_Spawned_Items_Number    			= 8;
GF_ALA_Spawned_Items_Number_random    	= 14;


//GF_ALA_Select	-->	1 = Load every Mod + Bohemia Items , 2 = Load every Mod - No Bohemia Items , 3 = Load Bohemia Items Only , 4 = Custom items only
GF_ALA_Select 							= 2;

GF_ALA_Blacklist_Zone_distance			= 1000;		//	Add here the distance from the Blacklist Zones
GF_ALA_Distanse_from_Players			= 300;		//	Add here the distance from players

GF_ALA_Create_Markers					= true;		//	Create a Marker for the Airdrops

GF_ALA_Spawn_Enemy						= false;		//	Spawn Enemy at the site
GF_ALA_Enemy_Side						= east;		//	This is for Normal Spawn and EOS , NOT for the DAC units

GF_ALA_Squad_Members					= 0;		//	+ floor random 5 below
GF_ALA_Squad_Members_random				= 0;

GF_ALA_set_AiSkill						= 0.50;
GF_ALA_set_AiSkill_random				= 0.50;

GF_ALA_Patrol_distance 					= 100;		//	The distance for BIS_fnc_taskPatrol
GF_ALA_Patrol_distance_random 			= 250;

fnc_simEnabled = {

	params["_this"];

	while{!IsTouchingGround _this} do
	{
		_this enableSimulation true;
		_this hideObject false;
		sleep 0.1;
	};
};


//	Type_of_Cargo_array - can be any object or vehicle
Type_of_Cargo_array = [
	"B_supplyCrate_F",
	"I_CargoNet_01_ammo_F"
	];

//________________	Add here your Blacklist Zones ( for more ) , these are included in the 3D editor to copy paste to your mission	________________

GF_ALA_Blacklist_Zone_1 = getMarkerPos "GF_ALA_Blacklist_Zone_1";
GF_ALA_Blacklist_Zone_2 = getMarkerPos "GF_ALA_Blacklist_Zone_2";
GF_ALA_Blacklist_Zone_3 = getMarkerPos "GF_ALA_Blacklist_Zone_3";
GF_ALA_Blacklist_Zone_4 = getMarkerPos "GF_ALA_Blacklist_Zone_4";
GF_ALA_Blacklist_Zone_5 = getMarkerPos "GF_ALA_Blacklist_Zone_5";


//________________	Enemy Array 	________________

GF_ALA_Pool_Infantry = [
	"O_Survivor_F"
	];



if (GF_ALA_Systemchat_info) then {
systemchat "GF Auto Loot Airdrops Script initializing";
};


GF_ALA_allPlayers = allUnits select {isPlayer _x && {!(_x isKindOf "HeadlessClient_F")}};
GF_ALA_centerPosition = getArray(configFile >> "CfgWorlds" >> worldName >> "centerPosition");
GF_ALA_size = worldsize;




//________________	Array 	________________


GF_ALA_Binocular_and_Nvg_array_Mod_Blacklist = [
	"mcc_sandbox_a3",
	"CUP_Weapons"		//	Example
	];

	//________________	GF_ALA_Assignable_Items_Mod_Blacklist 	________________

GF_ALA_Vehicle_array_Mod_Blacklist = [
	"mcc_sandbox_a3",
	"@CUP_Vehicles"		//	Example
	];

//________________	case	________________

_Array_Loaded = false;
_Select_items_Loaded = false;

private ["_items_case"];

switch (GF_ALA_Select) do {


case 1 : {

//________________	Load every Mod + Bohemia items	________________

GF_ALA_primaryWeapon_array = ("getNumber (_x >> 'type') isEqualTo 1 && getNumber (_x>> 'scope') isEqualTo 2" configClasses (configfile >> "CfgWeapons")) apply {configName _x};
GF_ALA_secondaryWeapon_array = ("getNumber (_x >> 'type') isEqualTo 4 && getNumber (_x>> 'scope') isEqualTo 2" configClasses (configfile >> "CfgWeapons")) apply {configName _x};
GF_ALA_handgunWeapon_array = ("getNumber (_x >> 'type') isEqualTo 2 && getNumber (_x>> 'scope') isEqualTo 2" configClasses (configfile >> "CfgWeapons")) apply {configName _x};
GF_ALA_Magazines_array = ("getNumber (_x >> 'scope') isEqualTo 2 && getNumber (_x >> 'type') in [256,16,2*256,3*256,6*256]"configClasses (configFile >> "CfgMagazines")) apply {configName _x};

GF_ALA_Uniform_array = ("getNumber (_x >> 'itemInfo' >> 'type') isEqualTo 801 && getNumber (_x>> 'scope') >1" configClasses (configfile >> "CfgWeapons")) apply {configName _x};
GF_ALA_Vests_array = ("getNumber (_x >> 'itemInfo' >> 'type') isEqualTo 701 && getNumber (_x>> 'scope') >1" configClasses (configfile >> "CfgWeapons")) apply {configName _x};
GF_ALA_Headgear_array = ("getNumber (_x >> 'itemInfo' >> 'type') isEqualTo 605 && getNumber (_x>> 'scope') >1" configClasses (configfile >> "CfgWeapons")) apply {configName _x};
GF_ALA_Backpacks_array = ("getNumber (_x >> 'isbackpack') isEqualTo 1 && getNumber (_x>> 'scope') >1 && getNumber (_x>> 'maximumLoad') != 0" configClasses (configfile >> "CfgVehicles")) apply {configName _x};
GF_ALA_Goggles_array = ("getNumber (_x >> 'scope') > 1" configClasses (configfile >> "CfgGlasses")) apply {configName _x};

GF_ALA_Items_array = ("getNumber (_x >> 'type') isEqualTo 4096 && getNumber (_x>> 'scope') >1" configClasses (configfile >> "CfgWeapons")) apply {configName _x};
GF_ALA_Attachments_array = ("getNumber (_x >> 'type') isEqualTo 131072 && getNumber (_x>> 'scope') >1" configClasses (configfile >> "CfgWeapons")) apply {configName _x};

GF_ALA_Binocular_and_Nvg_array = (
	"getNumber ( _x >> 'scope' ) isEqualTo 2
	&& getNumber ( _x >> 'type' ) in [ 131072, 4096 ]
	&& getNumber ( _x >> 'ItemInfo' >> 'type' ) in [ 0 , 616 ]
	"configClasses (configfile >> "CfgWeapons")
	) apply {configName _x};
	//	copyToClipboard str GF_ALA_Binocular_and_Nvg_array;


//________________	Airdrops Vehicle	________________

GF_ALA_Vehicle = ("
	getNumber (_x >> 'scope') >= 1
	&& ((configName _x isKindof 'Helicopter') or (configName _x isKindof 'plane'))
	&& (!(configName _x isKindof 'ParachuteBase'))
	&& (!(configName _x isKindof 'UAV'))
	&& (!(configName _x isKindof 'B_UAV_01_F'))
	&& (!(configName _x isKindof 'O_UAV_01_F'))
	&& (!(configName _x isKindof 'I_UAV_01_F'))
	&& (!(configName _x isKindof 'B_T_UAV_03_F'))
	&& (!(configName _x isKindof 'B_T_UAV_03_dynamicLoadout_F'))
	&& (!(configName _x isKindof 'UAV_06_base_F'))
	&& (!(configName _x isKindof 'C_IDAP_UAV_01_F'))
	" configClasses (configFile >> "CfgVehicles")) apply {configName _x};
	//	copyToClipBoard str GF_ALA_Vehicle;	//	uncomment to copy


_items_case = "Load every Mod + Bohemia items";
_Select_items_Loaded = true;
};


case 2 : {

//________________	Load every Mod / No Bohemia items	________________

GF_ALA_primaryWeapon_array = ("(!(getText( _x >> 'author' ) == 'Bohemia Interactive')) && getNumber (_x >> 'type') isEqualTo 1 && getNumber (_x>> 'scope') isEqualTo 2" configClasses (configfile >> "CfgWeapons")) apply {configName _x};
GF_ALA_secondaryWeapon_array = ("(!(getText( _x >> 'author' ) == 'Bohemia Interactive')) && getNumber (_x >> 'type') isEqualTo 4 && getNumber (_x>> 'scope') isEqualTo 2" configClasses (configfile >> "CfgWeapons")) apply {configName _x};
GF_ALA_handgunWeapon_array = ("(!(getText( _x >> 'author' ) == 'Bohemia Interactive')) && getNumber (_x >> 'type') isEqualTo 2 && getNumber (_x>> 'scope') isEqualTo 2" configClasses (configfile >> "CfgWeapons")) apply {configName _x};
GF_ALA_Magazines_array = ("(!(getText( _x >> 'author' ) == 'Bohemia Interactive')) && getNumber (_x >> 'scope') isEqualTo 2 && getNumber (_x >> 'type') in [256,16,2*256,3*256,6*256]"configClasses (configFile >> "CfgMagazines")) apply {configName _x};

GF_ALA_Uniform_array = ("(!(getText( _x >> 'author' ) == 'Bohemia Interactive')) && getNumber (_x >> 'itemInfo' >> 'type') isEqualTo 801 && getNumber (_x>> 'scope') >1" configClasses (configfile >> "CfgWeapons")) apply {configName _x};
GF_ALA_Vests_array = ("(!(getText( _x >> 'author' ) == 'Bohemia Interactive')) && getNumber (_x >> 'itemInfo' >> 'type') isEqualTo 701 && getNumber (_x>> 'scope') >1" configClasses (configfile >> "CfgWeapons")) apply {configName _x};
GF_ALA_Headgear_array = ("(!(getText( _x >> 'author' ) == 'Bohemia Interactive')) && getNumber (_x >> 'itemInfo' >> 'type') isEqualTo 605 && getNumber (_x>> 'scope') >1" configClasses (configfile >> "CfgWeapons")) apply {configName _x};
GF_ALA_Backpacks_array = ("(!(getText( _x >> 'author' ) == 'Bohemia Interactive')) && getNumber (_x >> 'isbackpack') isEqualTo 1 && getNumber (_x>> 'scope') >1 && getNumber (_x>> 'maximumLoad') != 0" configClasses (configfile >> "CfgVehicles")) apply {configName _x};
GF_ALA_Goggles_array = ("(!(getText( _x >> 'author' ) == 'Bohemia Interactive')) && getNumber (_x >> 'scope') > 1" configClasses (configfile >> "CfgGlasses")) apply {configName _x};

GF_ALA_Items_array = ("(!(getText( _x >> 'author' ) == 'Bohemia Interactive')) && getNumber (_x >> 'type') isEqualTo 4096 && getNumber (_x>> 'scope') >1" configClasses (configfile >> "CfgWeapons")) apply {configName _x};
GF_ALA_Attachments_array = ("(!(getText( _x >> 'author' ) == 'Bohemia Interactive')) && getNumber (_x >> 'type') isEqualTo 131072 && getNumber (_x>> 'scope') >1" configClasses (configfile >> "CfgWeapons")) apply {configName _x};

GF_ALA_Binocular_and_Nvg_array = (
	"(!(getText( _x >> 'author' ) == 'Bohemia Interactive'))
	&& getNumber ( _x >> 'scope' ) isEqualTo 2
	&& getNumber ( _x >> 'type' ) in [ 131072, 4096 ]
	&& getNumber ( _x >> 'ItemInfo' >> 'type' ) in [ 0 , 616 ]
	"configClasses (configfile >> "CfgWeapons")
	) apply {configName _x};
	//	copyToClipboard str GF_ALA_Binocular_and_Nvg_array;


//________________	Airdrops Vehicle	________________

GF_ALA_Vehicle = ("
	(!(getText( _x >> 'author' ) == 'Bohemia Interactive'))
	&& getNumber (_x >> 'scope') >= 1
	&& ((configName _x isKindof 'Helicopter') or (configName _x isKindof 'plane'))
	&& (!(configName _x isKindof 'ParachuteBase'))
	&& (!(configName _x isKindof 'UAV'))
	&& (!(configName _x isKindof 'B_UAV_01_F'))
	&& (!(configName _x isKindof 'O_UAV_01_F'))
	&& (!(configName _x isKindof 'I_UAV_01_F'))
	&& (!(configName _x isKindof 'B_T_UAV_03_F'))
	&& (!(configName _x isKindof 'B_T_UAV_03_dynamicLoadout_F'))
	&& (!(configName _x isKindof 'UAV_06_base_F'))
	&& (!(configName _x isKindof 'C_IDAP_UAV_01_F'))
	" configClasses (configFile >> "CfgVehicles")) apply {configName _x};
	//	copyToClipBoard str GF_ALA_Vehicle;	//	uncomment to copy


_items_case = "Load every Mod - No Bohemia items";
_Select_items_Loaded = true;
};


case 3 : {

//________________	Bohemia items Only	________________

GF_ALA_primaryWeapon_array = ("getText( _x >> 'author' ) == 'Bohemia Interactive' && getNumber (_x >> 'type') isEqualTo 1 && getNumber (_x>> 'scope') isEqualTo 2" configClasses (configfile >> "CfgWeapons")) apply {configName _x};
GF_ALA_secondaryWeapon_array = ("getText( _x >> 'author' ) == 'Bohemia Interactive' && getNumber (_x >> 'type') isEqualTo 4 && getNumber (_x>> 'scope') isEqualTo 2" configClasses (configfile >> "CfgWeapons")) apply {configName _x};
GF_ALA_handgunWeapon_array = ("getText( _x >> 'author' ) == 'Bohemia Interactive' && getNumber (_x >> 'type') isEqualTo 2 && getNumber (_x>> 'scope') isEqualTo 2" configClasses (configfile >> "CfgWeapons")) apply {configName _x};
GF_ALA_Magazines_array = ("getText( _x >> 'author' ) == 'Bohemia Interactive' && getNumber (_x >> 'scope') isEqualTo 2 && getNumber (_x >> 'type') in [256,16,2*256,3*256,6*256]"configClasses (configFile >> "CfgMagazines")) apply {configName _x};

GF_ALA_Uniform_array = ("getText( _x >> 'author' ) == 'Bohemia Interactive' && getNumber (_x >> 'itemInfo' >> 'type') isEqualTo 801 && getNumber (_x>> 'scope') >1" configClasses (configfile >> "CfgWeapons")) apply {configName _x};
GF_ALA_Vests_array = ("getText( _x >> 'author' ) == 'Bohemia Interactive' && getNumber (_x >> 'itemInfo' >> 'type') isEqualTo 701 && getNumber (_x>> 'scope') >1" configClasses (configfile >> "CfgWeapons")) apply {configName _x};
GF_ALA_Headgear_array = ("getText( _x >> 'author' ) == 'Bohemia Interactive' && getNumber (_x >> 'itemInfo' >> 'type') isEqualTo 605 && getNumber (_x>> 'scope') >1" configClasses (configfile >> "CfgWeapons")) apply {configName _x};
GF_ALA_Backpacks_array = ("getText( _x >> 'author' ) == 'Bohemia Interactive' && getNumber (_x >> 'isbackpack') isEqualTo 1 && getNumber (_x>> 'scope') >1 && getNumber (_x>> 'maximumLoad') != 0" configClasses (configfile >> "CfgVehicles")) apply {configName _x};
GF_ALA_Goggles_array = ("getText( _x >> 'author' ) == 'Bohemia Interactive' && getNumber (_x >> 'scope') > 1" configClasses (configfile >> "CfgGlasses")) apply {configName _x};

GF_ALA_Items_array = ("getText( _x >> 'author' ) == 'Bohemia Interactive' && getNumber (_x >> 'type') isEqualTo 4096 && getNumber (_x>> 'scope') >1" configClasses (configfile >> "CfgWeapons")) apply {configName _x};
GF_ALA_Attachments_array = ("getText( _x >> 'author' ) == 'Bohemia Interactive' && getNumber (_x >> 'type') isEqualTo 131072 && getNumber (_x>> 'scope') >1" configClasses (configfile >> "CfgWeapons")) apply {configName _x};

GF_ALA_Binocular_and_Nvg_array = (
	"getText( _x >> 'author' ) == 'Bohemia Interactive'
	&& (!(getText( _x >> 'DLC' ) in GF_ALA_Binocular_and_Nvg_array_Mod_Blacklist))
	&& getNumber ( _x >> 'scope' ) isEqualTo 2
	&& getNumber ( _x >> 'type' ) in [ 131072, 4096 ]
	&& getNumber ( _x >> 'ItemInfo' >> 'type' ) in [ 0 , 616 ]
	"configClasses (configfile >> "CfgWeapons")
	) apply {configName _x};
	//	copyToClipboard str GF_ALA_Binocular_and_Nvg_array;


//________________	Airdrops Vehicle	________________

GF_ALA_Vehicle = ("
	getText( _x >> 'author' ) == 'Bohemia Interactive'
	&& (!(getText( _x >> 'DLC' ) in GF_ALA_Vehicle_array_Mod_Blacklist))
	&& getNumber (_x >> 'scope') >= 1
	&& ((configName _x isKindof 'Helicopter') or (configName _x isKindof 'plane'))
	&& (!(configName _x isKindof 'ParachuteBase'))
	&& (!(configName _x isKindof 'UAV'))
	&& (!(configName _x isKindof 'B_UAV_01_F'))
	&& (!(configName _x isKindof 'O_UAV_01_F'))
	&& (!(configName _x isKindof 'I_UAV_01_F'))
	&& (!(configName _x isKindof 'B_T_UAV_03_F'))
	&& (!(configName _x isKindof 'B_T_UAV_03_dynamicLoadout_F'))
	&& (!(configName _x isKindof 'UAV_06_base_F'))
	&& (!(configName _x isKindof 'C_IDAP_UAV_01_F'))
	" configClasses (configFile >> "CfgVehicles")) apply {configName _x};
	//	copyToClipBoard str GF_ALA_Vehicle;	//	uncomment to copy


_items_case = "Load Bohemia items Only";
_Select_items_Loaded = true;
};


case 4 : {

/*
//________________	Custom items only	________________
It is posible to add everything to one array and the code below will manage the spawn ,
GF_ALA_cfgArray = [];
But then delete the arrays and their count below
*/

//	add the classnames	ex:
GF_ALA_primaryWeapon_array  = ["arifle_MX_SW_F"];
GF_ALA_secondaryWeapon_array = ["launch_NLAW_F"];
GF_ALA_handgunWeapon_array = ["hgun_P07_F"];
GF_ALA_Magazines_array = ["100Rnd_65x39_caseless_mag","16Rnd_9x21_Mag"];
GF_ALA_Uniform_array = ["U_B_CombatUniform_mcam_tshirt"];
GF_ALA_Vests_array = ["V_PlateCarrier2_rgr"];
GF_ALA_Headgear_array = ["H_HelmetB_grass"];
GF_ALA_Backpacks_array = ["B_AssaultPack_mcamo"];
GF_ALA_Goggles_array = ["G_Combat"];
GF_ALA_Items_array = ["FirstAidKit"];
GF_ALA_Attachments_array = ["acc_pointer_IR"];
GF_ALA_Binocular_and_Nvg_array = ["NVGoggles"];


//________________	Airdrops Vehicle Custom array	________________
//	If you want the wreck models , search for the line below , to comment the following :
//	_Vehicle setVectorUp [_banked,0,0]; //box is banked 90 degrees to the right

GF_ALA_Vehicle = [
	"Plane_Fighter_03_wreck_F",
	"Land_UWreck_Heli_Attack_02_F",
	"Land_Wreck_Heli_Attack_02_F",
	"Land_Wreck_Plane_Transport_01_F",
	"Plane_Fighter_01_wreck_F",
	"Plane_Fighter_02_wreck_F",
	"Plane_Fighter_04_wreck_F"
];


_items_case = "Custom items only";
_Select_items_Loaded = true;
};


};


//________________	_Array_Loaded	________________

waituntil {_Select_items_Loaded};
_Array_Loaded = true;



GF_ALA_cfgArray =
	GF_ALA_primaryWeapon_array
	+ GF_ALA_secondaryWeapon_array
	+ GF_ALA_handgunWeapon_array
	+ GF_ALA_Magazines_array
	+ GF_ALA_Uniform_array
	+ GF_ALA_Vests_array
	+ GF_ALA_Headgear_array
	+ GF_ALA_Backpacks_array
	+ GF_ALA_Goggles_array
	+ GF_ALA_Items_array
	+ GF_ALA_Attachments_array
	+ GF_ALA_Binocular_and_Nvg_array;

private ["_marker","_x","_a","_Pos"];

_x = 0;
_a = 0;

waituntil {_Array_Loaded};

_here = [15738.3,8992.92,1548.03];
_type = "RHS_C130J";
newCargoPlane = createVehicle [_type, _here, [], 50, "FLY"];

_type = "B_Survivor_F";
_group = creategroup west;
_init = "newCargoPiolt1 = this; {_x moveInDriver newCargoPlane} forEach units group this;";
_skill = 1;
_rank = "PRIVATE";

_type createUnit [[0,0,0],_group,_init,_skill,_rank];

newCargoPiolt1 setBehaviour "AWARE";

newCargoPlane flyInHeight 300;

clearWeaponCargo newCargoPlane;
clearItemCargoGlobal newCargoPlane;
clearMagazineCargoGlobal newCargoPlane;

//_airdropZone = selectRandom ["greenZone","blueZone","yellowZone","redZone"];
_airdropZone = selectRandom ["redZone","greenZone","blackZone"];

if(_airdropZone == "greenZone") then
{
	_randomAirdropArea = selectRandom [1,2,3];
	if(_randomAirdropArea == 1) then
	{
		[[30720,13360.4,651.758],[0,13360.4,651.758],[38,42,46],90] spawn compile preprocessFile "functions\fnc_airdrop.sqf";
	};
	if(_randomAirdropArea == 2) then
	{
		[[30720,13360.4,651.758],[118.602,14644.4,651.758],[38,42,46],90] spawn compile preprocessFile "functions\fnc_airdrop.sqf";
	};
	if(_randomAirdropArea == 3) then
	{
		[[16380.7,22212,480.196],[118.602,10997.2,651.758],[38,42,46],90] spawn compile preprocessFile "functions\fnc_airdrop.sqf";
	};
	systemChat format ["An airdrop is landing in the green zone"];
};

if(_airdropZone == "redZone") then
{
	_randomAirdropArea = selectRandom [1,2,3];
	if(_randomAirdropArea == 1) then
	{
		[[23832.6,7498.9,508.69],[9018.4,17060,489.082],[30,40,50],110] spawn compile preprocessFile "functions\fnc_airdrop.sqf";
	};
	if(_randomAirdropArea == 2) then
	{
		[[12604.2,7830.2,597.013],[12153.8,19045.1,608.672],[30,40,50],180] spawn compile preprocessFile "functions\fnc_airdrop.sqf";
	};
	if(_randomAirdropArea == 3) then
	{
		[[21451,25844.4,844.898],[8998,14067.1,628.689],[30,40,50],80] spawn compile preprocessFile "functions\fnc_airdrop.sqf";
	};
	systemChat format ["An airdrop is landing in the red zone"];
};

if(_airdropZone == "blackZone") then
{
	_randomAirdropArea = selectRandom [1,2,3];
	if(_randomAirdropArea == 1) then
	{
		[[20908.6,1743.62,844.899],[20452.7,12169.5,605.989],[30,40,45],180] spawn compile preprocessFile "functions\fnc_airdrop.sqf";
	};
	if(_randomAirdropArea == 2) then
	{
		[[20452.7,12169.5,605.989],[20908.6,1743.62,844.899],[30,40,45],0] spawn compile preprocessFile "functions\fnc_airdrop.sqf";
	};
	if(_randomAirdropArea == 3) then
	{
		[[26771.8,7569.61,844.901],[15876,8382.73,754.898],[30,40,50],90] spawn compile preprocessFile "functions\fnc_airdrop.sqf";
	};
	systemChat format ["An airdrop is landing in the black zone"];
};
//________________	Spawn Loot 	________________

for "_i" from 1 to GF_ALA_Spawned_Items_Number + random GF_ALA_Spawned_Items_Number_random do {

private ["_Loot","_Item","_magazines","_Item_magazines","_getText","_Color","_Marker","_Text"];

};