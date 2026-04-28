params["_unit","_isDead"];
if(_isDead) then
{
    removeAllWeapons _unit;
    removeAllItems _unit;
    removeUniform _unit;
    removeHeadgear _unit;
    removeGoggles _unit;

    _headgear = ["CUP_H_PMC_Beanie_Black","H_Beret_blk","CUP_H_PMC_Cap_Burberry","CUP_H_PMC_Cap_Back_Tan","CUP_H_US_patrol_cap_OD","CUP_H_CDF_Beret_UN","rhs_beret_milp","CUP_H_SLA_Beret","CUP_H_RUS_SSH68_olive","CUP_H_PMC_Beanie_Khaki","CUP_H_SLA_BeanieGreen","CUP_H_USMC_BOONIE_WDL","rhsusf_patrolcap_ocp"];
    _uniform = ["rvg_bandit_1","U_BG_Guerrilla_6_1","U_I_G_resistanceLeader_F","CUP_U_O_CHDKZ_Lopotev","rvg_hoodie_grey","U_I_G_Story_Protagonist_F","CUP_U_B_CZ_WDL_TShirt","U_BG_Guerilla1_1_rvg","CUP_U_I_GUE_Anorak_03","CUP_U_I_GUE_Flecktarn3","CUP_U_I_GUE_Anorak_01","CUP_U_B_BDUv2_gloves_dirty_DPM","rhs_uniform_FROG01_wd","rhs_uniform_g3_m81","rhs_uniform_g3_rgr","rhs_uniform_g3_mc","rhs_uniform_emr_patchless","CUP_I_B_PMC_Unit_22","CUP_I_B_PMC_Unit_21","CUP_I_B_PMC_Unit_19","CUP_I_B_PMC_Unit_13","CUP_I_B_PMC_Unit_14","rhs_uniform_flora_patchless","rhs_uniform_bdu_erdl","CUP_I_B_PMC_Unit_7","CUP_I_B_PMC_Unit_11","rhs_uniform_cu_ocp","CUP_U_B_BAF_MTP_S3_RolledUp","CUP_U_B_BAF_MTP_S5_UnRolled","CUP_U_I_Ghillie_Top","rhs_uniform_gorka_r_y_gloves","CUP_U_I_GUE_Woodland1","CUP_U_O_Partisan_TTsKO","CUP_U_O_Partisan_TTsKO_Mixed","CUP_U_C_Policeman_01","CUP_U_O_RUS_VSR93_VDV_rolled_up_gloves2","CUP_U_O_RUS_Gorka_Green","CUP_U_O_RUS_Gorka_Partizan_A","CUP_U_O_RUS_Gorka_Partizan","CUP_U_O_SLA_Green","rhs_uniform_acu_ucp2","CUP_U_B_FR_DirAction","CUP_U_B_FR_Corpsman","CUP_U_B_FR_Light","CUP_U_B_FR_Scout3","CUP_U_O_TK_Green","CUP_U_O_TK_MixedCamo","rhs_uniform_emr_des_patchless","CUP_U_O_SLA_Desert"];

    _sidearm = ["rhs_weap_svdp","rhsusf_weap_m1911a1","rhsusf_weap_m1911a1","rhsusf_weap_glock17g4","rhsusf_weap_glock17g4","rhsusf_weap_glock17g4","CUP_srifle_Remington700","rhsusf_weap_m9","rhsusf_weap_m9","rhs_weap_makarov_pm","CUP_SKS","CUP_srifle_Mosin_Nagant","rhs_weap_6p53"];

    _vest = ["CUP_V_I_Guerilla_Jacket","rvg_rangemaster_2","rvg_bandolier_1","rvg_bandolier_3","rhs_belt_AK_GL","CUP_V_OI_TKI_Jacket1_04","CUP_V_OI_TKI_Jacket1_03"];

    switch (player getVariable "SurvivorPerk") do
    {
        case 1:
        {
            _sidearmsLvl1 = ["rhsusf_weap_MP7A2_folded","CUP_sgun_M1014","CUP_srifle_M14"];
            _headgearLvl1 = ["CUP_H_USArmy_MICH_M81","H_ShemagOpen_tan","CUP_H_TK_Helmet"];
            _vestLvl1 = ["CUP_V_B_PASGT_no_bags_CCE","CUP_V_RUS_Smersh_New_Radio","CUP_V_I_RACS_Carrier_Rig_2"];
            _uniformLvl1 = ["U_B_CombatUniform_mcam_tshirt","CUP_U_USNavy_LHD_crew_Green","CUP_U_I_GUE_Anorak_03"];

            _sidearm append _sidearmsLvl1;
            _headgear append _headgearLvl1;
            _vest append _vestLvl1;
            _uniform append _uniformlvl1;
        };
        case 2:
        {
            _sidearmsLvl1 = ["rhsusf_weap_MP7A2_folded","CUP_sgun_M1014","CUP_srifle_M14","CUP_arifle_L86A2","CUP_arifle_Sa58_Klec","CUP_arifle_G3A3_ris"];
            _headgearLvl1 = ["CUP_H_USArmy_MICH_M81","H_ShemagOpen_tan","CUP_H_TK_Helmet","CUP_H_LWHv2_MARPAT","rhsusf_lwh_helmet_M1942","CUP_H_USArmy_Helmet_M1_btp"];
            _vestLvl1 = ["CUP_V_B_PASGT_no_bags_CCE","CUP_V_RUS_Smersh_New_Radio","CUP_V_I_RACS_Carrier_Rig_2","CUP_V_CZ_vest16","CUP_V_B_Eagle_SPC_Empty","CUP_V_I_RACS_Carrier_Vest_wdl"];
            _uniformLvl1 = ["U_B_CombatUniform_mcam_tshirt","CUP_U_USNavy_LHD_crew_Green","CUP_U_I_GUE_Anorak_03","CUP_U_B_BDUv2_roll2_gloves_DPM_OD","CUP_U_B_BAF_DPM_UBACSTSHIRT","rvg_survivor"];

            _sidearm append _sidearmsLvl1;
            _headgear append _headgearLvl1;
            _vest append _vestLvl1;
            _uniform append _uniformlvl1;
        };
        case 3:
        {
            _sidearmsLvl1 = ["rhsusf_weap_MP7A2_folded","CUP_sgun_M1014","CUP_srifle_M14","CUP_arifle_L86A2","CUP_arifle_Sa58_Klec","CUP_arifle_G3A3_ris","rhs_weap_ak74m","rhs_weap_ak104_zenitco01"];
            _headgearLvl1 = ["CUP_H_USArmy_MICH_M81","H_ShemagOpen_tan","CUP_H_TK_Helmet","CUP_H_LWHv2_MARPAT","rhsusf_lwh_helmet_M1942","CUP_H_USArmy_Helmet_M1_btp","CUP_H_RUS_6B47_v2_Summer","CUP_H_RUS_6B47_headset_goggles_desert"];
            _vestLvl1 = ["CUP_V_B_PASGT_no_bags_CCE","CUP_V_RUS_Smersh_New_Radio","CUP_V_I_RACS_Carrier_Rig_2","CUP_V_CZ_vest16","CUP_V_B_Eagle_SPC_Empty","CUP_V_I_RACS_Carrier_Vest_wdl","rhs_6b43","CUP_V_B_Armatus_BB_OD"];
            _uniformLvl1 = ["U_B_CombatUniform_mcam_tshirt","CUP_U_USNavy_LHD_crew_Green","CUP_U_I_GUE_Anorak_03","CUP_U_B_BDUv2_roll2_gloves_DPM_OD","CUP_U_B_BAF_DPM_UBACSTSHIRT","rvg_survivor","CUP_U_O_RUS_EMR_gloves_pads","CUP_U_CRYEG3_V1"];

            _sidearm append _sidearmsLvl1;
            _headgear append _headgearLvl1;
            _vest append _vestLvl1;
            _uniform append _uniformlvl1;
        };
    };
    
// Exported from Arsenal by Mne. Clash
    if(player getVariable "SurvivorPerk" == 4) then
    {
        [player] call efa_fnc_equip;
    }
    else
    {
        _unit addHeadgear selectRandom _headgear;
        _unit forceAddUniform selectRandom _uniform;
        _unit addWeapon selectRandom _sidearm;
        _unit addVest selectRandom _vest;
        _unit addweapon "ItemMap";

        _unit addMagazines [selectRandom getArray(configFile >> "CfgWeapons" >> (currentWeapon _unit) >> "magazines"), 3];

        _unit addItem "FirstAidKit";
        _unit addItem "FirstAidKit";
    };
};
