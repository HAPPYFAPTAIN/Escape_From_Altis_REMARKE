params ["_group","_side","_grenades"];
{
	removeAllWeapons _x;
	removeAllItems _x;
	removeAllAssignedItems _x;
	removeUniform _x;
	removeVest _x;
	removeBackpack _x;
	removeHeadgear _x;
	removeGoggles _x;

	switch (_side) do
	{
		case east:
		{
			private["_uniforms","_vests","_headgears","_facewears","_weapons"];
			_uniforms = selectRandom["CUP_U_O_RUS_M88_MSV","CUP_U_O_RUS_M88_MSV_rolled_up"];
			_vests = selectRandom["CUP_V_CPC_weaponsbelt_coy","CUP_V_CPC_tlbelt_coy"];
			_headgears = selectRandom["CUP_H_SLA_Beret","CUP_H_PMC_Cap_Tan"];
			_facewears = selectRandom["CUP_G_Scarf_Face_Tan","CUP_Beard_Brown"];
			_weapons = selectRandom["CUP_arifle_AK12_black","CUP_arifle_AK74M_railed_afg"];
			_x addWeapon _weapons;
			_x addPrimaryWeaponItem "rhs_30Rnd_545x39_7N6_AK";
			_x forceAddUniform _uniforms;
			_x addVest _vests;
			for "_i" from 1 to 3 do {_x addItemToUniform "FirstAidKit";};
			if(_grenades) then
			{
				if(selectRandom[1,2] == 1) then
				{
					_x addItemToUniform "CUP_HandGrenade_RGO";
					if(selectRandom[1,2] == 1) then
					{
						_x addItemToUniform "SmokeShell";
						_x addItemToUniform "rhs_mag_rgd5";
					};
				};
			};
			for "_i" from 1 to 5 do {_x addItemToVest "rhs_30Rnd_545x39_7N6_AK";};
			_x addHeadgear _headgears;
			_x addGoggles _facewears;
			_x reload [currentMuzzle _x,currentMagazine _x];
		};
		case resistance:
		{
			private["_uniforms","_vests","_headgears","_facewears","_weapons"];
			_uniforms = selectRandom["CUP_U_B_BDUv2_roll2_gloves_dirty_Alpenflage","CUP_U_B_BDUv2_gloves_Alpenflage","CUP_U_B_BDUv2_roll2_gloves_Alpenflage"];
			_vests = selectRandom["CUP_V_RUS_Smersh_New_Light","CUP_V_CZ_NPP2006_nk_des","rhsusf_plateframe_rifleman"];
			_headgears = selectRandom["CUP_H_US_BOONIE_Alpenflage","CUP_H_SLA_BeretRed","CUP_H_Ger_M92_Tan_GG_CB"];
			_facewears = selectRandom["rvg_bandanaAvi_3","CUP_G_ESS_BLK_Scarf_Face_Red","rhs_balaclava"];
			_weapons = selectRandom["CUP_arifle_FNFAL5061_wooden","CUP_arifle_FNFAL","CUP_arifle_FNFAL_railed_desert"];
			_x addWeapon _weapons;
			_x addPrimaryWeaponItem "rhs_30Rnd_545x39_7N6_AK";
			_x forceAddUniform _uniforms;
			_x addVest _vests;
			for "_i" from 1 to 3 do {_x addItemToUniform "FirstAidKit";};
			if(_grenades) then
			{
				if(selectRandom[1,2] == 1) then
				{
					_x addItemToUniform "CUP_HandGrenade_RGO";
					if(selectRandom[1,2] == 1) then
					{
						_x addItemToUniform "SmokeShell";
						_x addItemToUniform "rhs_mag_rgd5";
					};
				};
			};
			for "_i" from 1 to 5 do {_x addItemToVest "CUP_20Rnd_762x51_FNFAL_M";};
			_x addHeadgear _headgears;
			_x addGoggles _facewears;
			_x reload [currentMuzzle _x,currentMagazine _x];
		};
		case west:
		{
			private["_uniforms","_vests","_headgears","_facewears","_weapons"];
			_uniforms = selectRandom["CUP_U_CRYE_TAN_Roll","CUP_U_CRYE_RGR_Full","CUP_U_CRYE_MCAM_NP_Full"];
			_vests = selectRandom["CUP_V_JPC_tlbelt_rngr","CUP_V_CPC_Fastbelt_rngr","CUP_V_B_RRV_DA1"];
			_headgears = selectRandom["CUP_H_Ger_M92_RGR","CUP_H_Ger_M92_Tan","CUP_H_Ger_M92","rhsusf_bowman_cap"];
			_facewears = selectRandom["CUP_G_ESS_BLK_Dark","CUP_G_ESS_BLK_Scarf_Face_Red","CUP_G_Scarf_Face_Grn"];
			_weapons = selectRandom["rhs_weap_m16a4_carryhandle","CUP_arifle_Mk16_STD_AFG_black","CUP_arifle_M4A1_standard_black"];
			_x addWeapon _weapons;
			_x addPrimaryWeaponItem "rhs_mag_30Rnd_556x45_M855A1_Stanag";
			_x forceAddUniform _uniforms;
			_x addVest _vests;
			for "_i" from 1 to 3 do {_x addItemToUniform "FirstAidKit";};
			if(_grenades) then
			{
				if(selectRandom[1,2] == 1) then
				{
					_x addItemToUniform "rhs_mag_m67";
					if(selectRandom[1,2] == 1) then
					{
						_x addItemToUniform "SmokeShell";
						_x addItemToUniform "rhs_mag_m67";
					};
				};
			};
			for "_i" from 1 to 5 do {_x addItemToVest "rhs_mag_30Rnd_556x45_M855A1_Stanag";};
			_x addHeadgear _headgears;
			_x addGoggles _facewears;

			_x reload [currentMuzzle _x,currentMagazine _x];
		};
	};
} foreach units group _group;