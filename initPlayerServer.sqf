/*
    Author - HoverGuy
    © All Fucks Reserved
    Website - http://www.sunrise-production.com
    Player server initialization
*/
params["_player"];

[_player] execVM "HG\Setup\fn_playerServerInitialization.sqf";
[_player] join grpNull;

if (serverCommandAvailable "#kick" or isServer) then
{
	_player setVariable["isAdmin",true];
};

execVM "Perk System\XP\fnc_addXP.sqf";
if(!isDedicated and count allPlayers == 1) then {[_player] execVM "AI_Cleanup.sqf";};

rvg_launchers = ["",""];
rvg_nvgs = [];

rvg_uniforms_lv1 = ["rhs_uniform_emr_des_patchless","rhs_uniform_emr_patchless","rhs_uniform_flora_patchless","rhs_uniform_FROG01_wd","rhs_uniform_g3_m81","rhs_uniform_g3_rgr","rhs_uniform_g3_mc","CUP_I_B_PMC_Unit_20","CUP_I_B_PMC_Unit_22","CUP_I_B_PMC_Unit_21","CUP_I_B_PMC_Unit_19","CUP_I_B_PMC_Unit_13","CUP_I_B_PMC_Unit_14","CUP_I_B_PMC_Unit_15","CUP_I_B_PMC_Unit_3","CUP_I_B_PMC_Unit_7","CUP_I_B_PMC_Unit_11","CUP_I_B_PMC_Unit_23","CUP_U_B_CZ_WDL_TShirt","CUP_U_O_CHDKZ_Commander","CUP_U_I_Ghillie_Top","CUP_U_B_USMC_MARPAT_WDL_RollUpKneepad","CUP_U_I_GUE_Woodland1","CUP_U_C_Policeman_01","CUP_U_I_RACS_PilotOverall","CUP_U_O_RUS_Gorka_Green","CUP_U_O_RUS_Gorka_Partizan_A","CUP_U_O_RUS_Gorka_Partizan","CUP_U_O_RUS_EMR_1_VDV","CUP_U_O_RUS_EMR_1","CUP_U_O_SLA_Green","CUP_U_B_FR_SpecOps","CUP_U_B_FR_DirAction","CUP_U_B_FR_Corpsman","CUP_U_B_FR_Light","CUP_U_B_FR_Scout3","CUP_U_O_TK_Green","CUP_U_O_TK_MixedCamo","CUP_U_B_USMC_PilotOverall"];

rvg_uniforms_lv0 = ["rhs_uniform_gorka_r_g","rhs_uniform_gorka_r_y","CUP_U_I_GUE_Anorak_01","CUP_U_I_GUE_Anorak_03","CUP_U_I_GUE_Anorak_02","CUP_U_B_BAF_DPM_Tshirt","CUP_U_O_CHDKZ_Bardak","CUP_U_O_CHDKZ_Lopotev","CUP_U_O_CHDKZ_Kam_03","CUP_U_O_CHDKZ_Kam_01","CUP_U_O_CHDKZ_Kam_04","CUP_U_C_Citizen_02","CUP_U_C_Citizen_01","CUP_U_C_Citizen_04","CUP_U_C_Citizen_03","CUP_U_B_GER_Flecktarn_2","CUP_O_TKI_Khet_Jeans_04","CUP_O_TKI_Khet_Jeans_02","CUP_O_TKI_Khet_Jeans_01","CUP_U_I_GUE_Flecktarn2","CUP_U_I_GUE_Flecktarn3","CUP_U_I_GUE_Flecktarn","CUP_B_USMC_Navy_Brown","CUP_B_USMC_Navy_Green","CUP_B_USMC_Navy_Red","CUP_B_USMC_Navy_White","CUP_B_USMC_Navy_Yellow","CUP_U_C_Pilot_01","CUP_U_C_Profiteer_02","CUP_U_C_Profiteer_03","CUP_U_C_Profiteer_01","CUP_U_C_Profiteer_04","CUP_U_C_Rocker_02","CUP_U_O_SLA_Overalls_Pilot","CUP_U_O_SLA_Overalls_Tank","CUP_U_C_Woodlander_01","CUP_U_C_Woodlander_02","CUP_U_C_Woodlander_03","CUP_U_C_Woodlander_04","CUP_U_C_Worker_03","CUP_U_C_Worker_04","CUP_U_C_Worker_02"];

rvg_vests = ["rhs_6b13_EMR_6sh92","rhs_6b2_chicom","rhs_6b23_6sh116_od","rhs_6b23_6sh116_vog_od","rhs_6b23_6sh92_headset","rhs_6b3_AK_3","rhs_6b3_AK","rhs_6b3_holster","rhs_6b3_VOG_2","CUP_V_RUS_6B3_Flora_1","CUP_V_O_SLA_Flak_Vest03","CUP_V_O_SLA_Flak_Vest01","CUP_V_O_SLA_Flak_Vest02","rhs_6b43","rhs_6b45_rifleman","rhs_6sh117_rifleman","rhs_6sh117_grn","rhs_6sh92_digi","CUP_V_B_Interceptor_Grenadier_Grey","CUP_V_B_Interceptor_Grenadier_DCU","CUP_V_B_Interceptor_Rifleman_Olive","CUP_V_B_GER_Carrier_Vest","CUP_V_B_GER_Vest_1","CUP_V_CPC_medical_rngr","CUP_V_CPC_communications_rngr","CUP_V_B_GER_Carrier_Vest_3","CUP_V_JPC_communicationsbelt_rngr","CUP_V_O_SLA_M23_1_OD","CUP_V_O_TK_Vest_2","CUP_V_B_RRV_DA1","CUP_V_B_MTV_TL","CUP_V_I_Carrier_Belt","CUP_V_I_Guerilla_Jacket","CUP_V_B_PASGT_CCE","CUP_V_B_PASGT","CUP_V_B_PASGT_OD","CUP_V_B_RRV_TL","CUP_V_RUS_Smersh_2","CUP_V_B_Eagle_SPC_RTO","CUP_V_OI_TKI_Jacket1_04","CUP_V_OI_TKI_Jacket1_06","CUP_V_OI_TKI_Jacket1_05","CUP_V_OI_TKI_Jacket1_03","CUP_V_OI_TKI_Jacket4_05","CUP_V_OI_TKI_Jacket4_06","CUP_V_OI_TKI_Jacket4_03","CUP_V_OI_TKI_Jacket4_01","CUP_V_O_SLA_Carrier_Belt03","CUP_V_O_SLA_Carrier_Belt02","CUP_V_B_Delta_2","rhsusf_spc_crewman","rhsusf_spc_squadleader","rhsusf_spcs_ucp_rifleman_alt","rhsusf_spcs_ucp_squadleader","rhsusf_spcs_ucp_teamleader","rhsusf_plateframe_rifleman","rhsusf_mbav_rifleman","rhs_suspender_AK","rhs_suspender_AK8_chestrig","rhs_suspender_AK4","rhs_lifchik_vog","rhs_chicom","rhs_chicom_khk","rhs_belt_AK","rhs_6sh92_digi_vog_headset","rhs_6sh117_nco_azart","rhs_6b23_digi_6sh92_vog","CUP_V_B_LBT_LBV_US_MCam","CUP_V_B_RRV_DA1_CB","CUP_V_B_Interceptor_Rifleman_M81","CUP_V_B_LBT_LBV_OD","CUP_V_B_GER_PVest_Fleck_RFL_LT","CUP_V_B_GER_PVest_Fleck_Med","CUP_V_RUS_6B45_1","CUP_V_RUS_6B45_4","CUP_Vest_RUS_6B45_Sh117","rhsusf_spc","CUP_V_CPC_tlbelt_rngr","rhs_belt_AK_GL"];

rvg_headGears = ["CUP_H_LWHv2_desert","CUP_H_RUS_6B47_goggles_desert","CUP_H_RUS_6B47_SF_headset_desert","CUP_H_RUS_6B27_headset","rhsusf_ach_bare_tan","CUP_H_RUS_K6_3_Shield_Down_khaki","CUP_H_CZ_Helmet09","CUP_H_RUS_6B47_SF","CUP_H_USArmy_ECH_GCOVEREDMARPAT_des","CUP_H_LWHv2_MARPAT","CUP_H_Ger_M92_Cover_GG_CB","rhs_6b7_1m_bala1_flora","CUP_H_BAF_MTP_Mk7","CUP_H_RUS_Altyn_Goggles_black","CUP_H_RUS_Balaclava_Ratnik_Headphones","CUP_H_PMC_Beanie_Headphones_Khaki","rhs_6b47","CUP_H_FR_Boonie_DES","CUP_H_US_patrol_cap_OD","CUP_H_RUS_SSH68_olive","CUP_H_TKI_Lungee_05","CUP_H_RUS_ZSH_1_Goggles","CUP_H_TK_Beret","CUP_H_Ger_Cap_EP_Grn2","CUP_H_Ger_M92_GG","CUP_H_CDF_H_PASGT_UN","rhs_6b28_green_bala","rhs_altyn_novisor_ess","rhs_beanie_green","rhs_altyn_novisor_ess_bala","rhs_6b28_green","rhsusf_ach_helmet_ucp","CUP_H_CZ_Helmet02","CUP_H_SLA_OfficerCap","CUP_H_CDF_H_PASGT_MNT"];

rvg_goggles = ["rhsusf_shemagh_grn","rhsusf_shemagh2_grn","rhsusf_shemagh_od","rhsusf_shemagh2_od","rhsusf_shemagh_tan","rhsusf_shemagh2_tan","rhsusf_shemagh_gogg_grn","rhsusf_shemagh2_gogg_grn","rhs_ess_black","rhs_scarf","CUP_TK_NeckScarf","CUP_FR_NeckScarf","CUP_FR_NeckScarf2","L_Shemagh_Tan"];

rvg_backpacks = ["rhsusf_assault_eagleaiii_coy","rhs_medic_bag","rhsusf_assault_eagleaiii_ucp","rhs_sidor","rhs_assault_umbts","rhs_assault_umbts_engineer_empty","CUP_B_AlicePack_Khaki","CUP_B_AlicePack_Bedroll","CUP_B_CivPack_WDL","CUP_B_ACRPara_m95","CUP_B_ACRScout_m95","CUP_B_GER_Pack_Flecktarn","CUP_B_SLA_Medicbag","CUP_B_RUS_Backpack"];

rvg_weapons = ["CUP_hgun_M17_Black","CUP_hgun_Glock17_tan","CUP_hgun_Glock17","CUP_hgun_Duty","rhsusf_weap_glock17g4","CUP_hgun_Phantom","CUP_hgun_PMM","rhsusf_weap_MP7A2_folded","CUP_hgun_CZ75","rhs_weap_makarov_pm","CUP_hgun_M9A1","CUP_hgun_Colt1911","rhsusf_weap_m9","rhsusf_weap_m1911a1","CUP_hgun_SA61","rhsusf_weap_MP7A2_desert","rhsusf_weap_MP7A2","rhsusf_weap_MP7A2_aor1","rhsusf_weap_MP7A2_winter","rhsusf_weap_MP7A2","rhsusf_weap_MP7A2_aor1","rhsusf_weap_MP7A2_desert","rhsusf_weap_MP7A2_winter","CUP_smg_Mac10","CUP_hgun_Mac10","CUP_smg_MP7","CUP_hgun_MicroUzi","CUP_arifle_SR3M_Vikhr","CUP_hgun_Deagle","CUP_smg_p90_black","CUP_smg_bizon","CUP_arifle_OTS14_GROZA_762","rhs_weap_mk18_KAC_bk","rhs_weap_mk18_KAC","CUP_srifle_VSSVintorez_VFG","CUP_smg_vityaz","CUP_smg_vityaz","CUP_arifle_mk18_black","CUP_srifle_VSSVintorez_flash","CUP_arifle_M16A1E1","CUP_arifle_AKS74_Early","CUP_smg_MP5A5","CUP_arifle_G36C","CUP_arifle_ACRC_blk_556","CUP_arifle_Sa58P","CUP_arifle_Colt727","CUP_arifle_M4A1","CUP_arifle_SBR_black","rhs_weap_ak104_zenitco01_b33","CUP_arifle_Mk16_CQC_AFG_black","CUP_arifle_Mk16_CQC_AFG_woodland","rhs_weap_vss","rhs_weap_akm","CUP_smg_MP5SD6","CUP_arifle_ACR_tan_68","rhs_weap_akmn","CUP_arifle_AK74M_top_rail","CUP_arifle_AKMS","rhs_weap_hk416d10","rhs_weap_hk416d10_LMT","rhs_weap_m4_carryhandle","rhs_weap_m4_mstock","CUP_srifle_Mk12SPR","CUP_arifle_AK103_railed","rhs_weap_aks74u","rhs_weap_m16a4","rhs_weap_m16a4_imod","rhs_weap_m16a4_carryhandle","CUP_arifle_M4A1_standard_black","CUP_arifle_M4A3_black","CUP_arifle_AK47","CUP_arifle_M4A1_SOMMOD_Grip_black","CUP_arifle_AUG_A1","CUP_arifle_CZ805_A1","CUP_Famas_F1","rhs_weap_hk416d145","CUP_arifle_Mk16_STD_SFG","CUP_srifle_SVD_top_rail","rhs_weap_akms","rhs_weap_akms","CUP_arifle_Mk17_STD","rhs_weap_ak103","CUP_arifle_Galil_SAR_black","rhs_weap_aks74","rhs_weap_M590_8RD","rhs_weap_M590_5RD","rhs_weap_M590_8RD","CUP_arifle_L85A2_NG","CUP_arifle_L85A2","rhs_weap_aks74n","rhs_weap_aks74n","CUP_arifle_Mk20","rhs_weap_pm63","CUP_arifle_L85A2_G","CUP_srifle_Mosin_Nagant","rhs_weap_ak74","rhs_weap_ak74n","CUP_SKS","CUP_srifle_LeeEnfield","rhs_weap_ak74m","CUP_sgun_M1014_solidstock","CUP_sgun_M1014","CUP_arifle_Galil_556_black","CUP_arifle_Galil_556_black","CUP_arifle_FNFAL5061_wooden","CUP_arifle_DSA_SA58","CUP_arifle_G3A3_ris","rhs_weap_svdp","CUP_arifle_IMI_Romat","CUP_arifle_G3A3_ris_vfg","CUP_arifle_Galil_black","CUP_arifle_RPK74","rhs_weap_mk17_CQC","rhs_weap_m14","CUP_arifle_ACR_EGLM_wdl_556","CUP_arifle_Colt727_M203","rhs_weap_SCARH_USA_LB","rhs_weap_m14_ris","rhs_weap_m4_carryhandle_m203","CUP_arifle_AKMS_GL_Early","CUP_sgun_AA12","CUP_sgun_CZ584","rhs_weap_ak74_gp25","rhs_weap_ak74n_gp25","CUP_srifle_M21","CUP_srifle_m110_kac_black"];

rvg_LMG = ["rhs_weap_m4a1_blockII_KAC_bk","rhs_weap_m4a1_blockII_d","CUP_arifle_AK103_railed","CUP_srifle_M24_wdl","rhs_weap_rpk74m","CUP_lmg_minimi","CUP_srifle_AWM_wdl","CUP_srifle_M40A3","CUP_lmg_m249_pip1","CUP_lmg_PKM","CUP_lmg_Mk48","CUP_lmg_Pecheneg_B50_vfg","CUP_lmg_M60","CUP_lmg_MG3"];

rvg_WeaponItems = ["rhsusf_acc_compm4","rhs_acc_rakursPM","CUP_optic_CompM4","CUP_optic_Elcan","CUP_optic_CompM2_Black","CUP_optic_ZDDot"];

rvg_WeaponLights = ["acc_flashlight","rhsusf_acc_wmx","rhs_acc_2dpZenit","rhsusf_acc_M952V","CUP_acc_XM8_light_module","CUP_acc_Flashlight"];

if (isClass(configFile >> "CfgPatches" >> "hlc_core")) then
{
    NI_Arms = [
    "hlc_rifle_g3sg1ris",
    "hlc_rifle_c1A1",
    "hlc_rifle_G36C",
    "hlc_rifle_g3a3",
    "hlc_rifle_hk33a2",
    "hlc_rifle_416D10_st6",
    "hlc_rifle_416D10_ptato",
    "hlc_rifle_416D10_RAHG",
    "hlc_rifle_416D145C",
    "hlc_smg_mp5a3",
    "hlc_smg_mp5a4_tac",
    "hlc_rifle_ak74m",
    "hlc_rifle_ak12",
    "hlc_rifle_aks74",
    "hlc_rifle_aks74u",
    "hlc_rifle_akm",
    "hlc_rifle_ak74_dirty2",
    "hlc_rifle_M14",
    "hlc_rifle_M1903A1",
    "hlc_rifle_augsr_b",
    "hlc_wp_m16a2",
    "hlc_rifle_416D10"
    ];
    rvg_weapons pushBack NI_Arms;
};
sleep 10;
switch (_player getVariable "StealthPerk") do
{
    case 1:
    {
        _player setUnitTrait ["camouflageCoef",0.8]; 
        _player setUnitTrait ["audibleCoef",0.8];
    };
    case 2:
    {
        _player setUnitTrait ["camouflageCoef",0.6]; 
        _player setUnitTrait ["audibleCoef",0.6];
    };
    case 3:
    {
        _player setUnitTrait ["camouflageCoef",0.4]; 
        _player setUnitTrait ["audibleCoef",0.4];
    };
    case 4:
    {
        _player setUnitTrait ["camouflageCoef",0.2]; 
        _player setUnitTrait ["audibleCoef",0.2];
    };
};

_customAimCoef = _player getVariable "PlayerAimCoef";
_player setCustomAimCoef _customAimCoef;

_tasks_completed_exists = isNil {_player getVariable "tasks_completed"};
if (_tasks_completed_exists) then
{
    _player setVariable ["tasks_completed",0];
};

while{true} do
{
    sleep 10;
	_playerSpeedSet = _player getvariable "Speed";
	_player setAnimSpeedCoef _playerSpeedSet;
};
