params["_wpPos","_pos","_sleepArray","_dir"];

group newCargoPiolt1 addwaypoint [_wpPos, 0];
newCargoPlane setDir _dir;
newCargoPlane setPos _pos; 
uisleep floor random _sleepArray;
waitUntil{!isNull newCargoPlane};

_parachute = createVehicle ["B_Parachute_02_F",position newCargoPlane, [], 0, "FLY"];
waituntil{!isNull _parachute};
_Cargo_array = selectRandom Type_of_Cargo_array;
_Cargo = createVehicle [_Cargo_array, position _parachute, [], 0, 'NONE'];
waituntil{!isNull _Cargo};
_Cargo attachTo [_parachute,[0,0,0]];
_Cargo enableSimulation false;

clearItemCargoGlobal _Cargo;
clearWeaponCargoGlobal _Cargo;
clearMagazineCargoGlobal _Cargo;

_Cargo allowdamage false;
_parachute enableSimulation false;
_parachute setpos position newCargoPlane;
_gridPos = _Cargo call BIS_fnc_posToGrid;
_taskDescription = format ["An airdrop has been spotted at %1", str _gridPos];
_taskMarker = ["airdrop_task",'container'] call BIS_fnc_taskSetType;

[true, ["airdrop_task"], [_taskDescription, "Find Airdrop", _taskMarker], _Cargo, 1, 3, true] call BIS_fnc_taskCreate;
["airdrop_task",'container'] call BIS_fnc_taskSetType;

_Chemlight1 = "Chemlight_red" createVehicle (position _Cargo);
_Chemlight1 attachTo [_Cargo, [0,0.5,-0.4]];
_Chemlight2 = "Chemlight_red" createVehicle (position _Cargo);
_Chemlight2 attachTo [_Cargo, [0,-0.5,-0.4]];
_Smoke = "SmokeShellRed" createVehicle (position _Cargo);
_Smoke attachTo [_Cargo, [0,0,0]];

_parachute call fnc_simEnabled;

waitUntil {sleep 1; getPos _Cargo select 2 < 15};

_vel = velocity _Cargo;
_Cargo setVelocity _vel;

detach _Cargo;
_parachute disableCollisionWith _Cargo;
_Cargo enableSimulation true;

_time = time + 6;

_weapons = ["rhs_weap_m4a1_blockII_KAC_bk","rhs_weap_m4a1_blockII_d","CUP_arifle_AK103_railed","CUP_srifle_M24_wdl","CUP_lmg_minimi","CUP_srifle_M40A3","CUP_lmg_m249_pip1","CUP_lmg_PKM","CUP_lmg_Mk48","CUP_lmg_Pecheneg_B50_vfg","CUP_lmg_M60","CUP_lmg_MG3","CUP_arifle_Mk16_CQC_AFG_black","CUP_smg_MP7","CUP_hgun_MicroUzi","CUP_arifle_SR3M_Vikhr","CUP_arifle_L85A2_G","CUP_hgun_Glock17_tan","CUP_sgun_AA12","CUP_smg_p90_black","CUP_smg_bizon","rhs_weap_ak74_gp25","CUP_arifle_AKMS_GL_Early","rhs_weap_m14_ris","CUP_arifle_AK47","CUP_arifle_OTS14_GROZA_762","CUP_arifle_AK47","CUP_arifle_FNFAL5061_wooden","CUP_arifle_M4A1","CUP_arifle_AK103_railed","CUP_arifle_M16A1E1","CUP_arifle_Galil_black","rhs_weap_M590_8RD","rhs_weap_mk17_CQC","CUP_arifle_AKS74_Early","CUP_arifle_AKS74_Early","CUP_srifle_Mosin_Nagant","CUP_srifle_Mosin_Nagant","rhs_weap_hk416d10","rhs_weap_ak74n","CUP_hgun_MicroUzi","rhs_weap_m4_carryhandle_m203","CUP_srifle_VSSVintorez_VFG","CUP_SKS","CUP_SKS","rhs_weap_ak74n","rhs_weap_ak74","rhs_weap_ak74","CUP_arifle_AK47","CUP_arifle_IMI_Romat","CUP_srifle_Mk12SPR","CUP_smg_p90_black"];
_backpacks = ["rhs_medic_bag","rhsusf_assault_eagleaiii_coy","rhs_sidor","rhs_sidor","rhs_assault_umbts_engineer_empty","CUP_B_CivPack_WDL","CUP_B_ACRScout_m95","CUP_B_SLA_Medicbag","rhs_medic_bag","CUP_B_RUS_Backpack","B_AssaultPack_blk","CUP_B_IDF_Backpack","CUP_B_Kombat_Olive","CUP_B_RPGPack_Khaki","B_TacticalPack_blk","B_AssaultPack_sgg","CUP_B_RPGPack_Khaki"];
_helmets = ["CUP_H_RUS_K6_3_Shield_Down_khaki","CUP_H_RUS_ZSH_1_Goggles","rhs_6b28_green_bala","CUP_H_RUS_6B47_SF_headset_desert","CUP_H_RUS_Altyn_Goggles_black","rhs_6b28_green_bala","CUP_H_RUS_ZSH_1_Goggles","H_Shemag_olive","rhs_6b7_1m_ess","CUP_H_RUS_6B47","CUP_H_LWHv2_desert","rhs_6b28_green","CUP_H_RUS_SSH68_olive","CUP_H_RUS_SSH68_olive","CUP_H_RUS_SSH68_olive","CUP_H_CDF_H_PASGT_UN","CUP_H_CDF_H_PASGT_UN","CUP_H_LWHv2_MARPAT","CUP_H_CZ_Helmet02","CUP_H_CDF_H_PASGT_MNT","CUP_H_LWHv2_MARPAT","CUP_H_CZ_Helmet02","rhs_6b26_bala_green","CUP_H_US_patrol_cap_OD","rhs_6b28_green","rhs_beanie_green","rhs_beanie_green","H_BandCap_rvg","H_BandCap_rvg","rvg_bandage_2","CUP_H_RUS_Bandana_GSSh_Headphones","CUP_H_USArmy_Helmet_M1_plain_Olive","CUP_H_Ger_M92","CUP_H_Ger_M92_RGR_GG_CB","CUP_H_SLA_Helmet_BLK_worn","rhs_6b27m_green_ess","CUP_H_RUS_ZSH_Shield_Up","CUP_H_TKI_Lungee_05","rhs_ssh68_2","CUP_H_RUS_K6_3_Shield_Down_khaki","CUP_H_RUS_6B47_goggles_desert","CUP_H_RUS_6B27_headset","CUP_H_RUS_ZSH_1_Goggles"];
_vests = ["CUP_V_B_Delta_2","rhsusf_spc_crewman","rhsusf_spc_squadleader","rhsusf_spcs_ucp_rifleman_alt","rhsusf_spcs_ucp_squadleader","rhsusf_spcs_ucp_teamleader","rhsusf_plateframe_rifleman","rhsusf_mbav_rifleman","CUP_V_B_GER_PVest_Fleck_Med","CUP_V_RUS_6B45_1","CUP_V_RUS_6B45_4","CUP_Vest_RUS_6B45_Sh117","rhsusf_spc","CUP_V_B_LBT_LBV_US_MCam","rhs_6b23_6sh116_vog_od","rhs_6b23_6sh92_headset","CUP_V_CPC_communications_rngr","CUP_V_CPC_medical_rngr","CUP_V_B_LBT_LBV_OD","CUP_V_O_SLA_M23_1_OD","rhs_6b2_chicom","CUP_V_B_Interceptor_Rifleman_M81","CUP_V_O_SLA_M23_1_OD","CUP_V_O_SLA_Flak_Vest03","CUP_V_B_GER_Carrier_Vest_3","CUP_V_CPC_medical_rngr","CUP_V_B_RRV_DA1_CB","CUP_V_B_GER_PVest_Fleck_RFL_LT","CUP_V_I_Carrier_Belt","CUP_V_I_Carrier_Belt","CUP_V_B_PASGT","CUP_V_B_PASGT","CUP_V_B_PASGT_CCE","CUP_V_B_RRV_TL","CUP_V_RUS_Smersh_2","CUP_V_RUS_Smersh_2","rhs_6sh92_digi_vog_headset","CUP_V_B_Interceptor_Grenadier_DCU","CUP_V_B_Interceptor_Rifleman_Olive","CUP_V_B_RRV_DA1_CB","rhs_6b23_digi_6sh92_vog","rhs_chicom","CUP_V_B_Interceptor_Rifleman_M81","rhs_6sh117_nco_azart","CUP_V_O_SLA_Carrier_Belt03","CUP_V_RUS_6B3_Flora_1","CUP_V_B_GER_PVest_Fleck_RFL_LT","rhs_vydra_3m","CUP_V_B_ALICE","CUP_V_B_ALICE","CUP_V_RUS_Smersh_New_Buttpack","CUP_V_RUS_Smersh_New_Buttpack"];
_randomWeapon = selectRandom _weapons;
_Cargo addWeaponCargoGlobal [_randomWeapon,3];
_Cargo addItemCargoGlobal [selectRandom _vests,1];
_Cargo addItemCargoGlobal [selectRandom _helmets,1];
_Cargo addBackpackCargoGlobal [selectRandom _backpacks,1];
sleep 1;
_magazines = getArray(configFile >> "CfgWeapons" >> (_randomWeapon) >> "magazines"); 
_Cargo addMagazineCargoGlobal [selectRandom _magazines, selectRandom [3,4,5,6]];
_randomWeapon = selectRandom _weapons;
if(random 100 > 45) then {_Cargo addWeaponCargoGlobal [_randomWeapon,2]};
if(random 100 > 30) then {_Cargo addItemCargoGlobal [selectRandom _vests,2]};
if(random 100 > 45) then {_Cargo addItemCargoGlobal [selectRandom _helmets,2]};
if(random 100 > 20) then {_Cargo addBackpackCargoGlobal [selectRandom _backpacks,2]};
if(random 100 > 10) then {_Cargo addItemCargoGlobal ["FirstAidKit",selectRandom[1,1,2,3,4]]}; 
if(random 100 > 70) then {_Cargo addItemCargoGlobal ["MediKit",4]};
sleep 1;
_magazines = getArray(configFile >> "CfgWeapons" >> (_randomWeapon) >> "magazines"); 
_Cargo addMagazineCargoGlobal [selectRandom _magazines, selectRandom [3,4,5,6]];


_Pos = getPosATL _Cargo;
_Smoke = "SmokeShellRed" createVehicle (position _Cargo);
_Smoke attachTo [_Cargo, [0,0,0]];

_Marker_Number_Pos = format ["%1",_Pos];
_Marker_Pos = createMarker [_Marker_Number_Pos,_Pos];
_Marker_Pos setMarkerShape "ICON";
_Marker_Pos setMarkerType "hd_objective";
_Marker_Pos setMarkerColor "ColorCIV";
_Marker_Pos setMarkerText "Airdrop";
_Marker_Pos setMarkerSize [0.75,0.75];

sleep 10;
deleteVehicle newCargoPlane;
_Cargo addEventHandler ["ContainerOpened", {
	params ["_container", "_unit"];
	deleteMarker _Marker_Pos;
	["airdrop_task"] call BIS_fnc_deleteTask;
}];