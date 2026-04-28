/*
    Author - HoverGuy
    © All Fucks Reserved
	Website - http://www.sunrise-production.com
	
    Defines available gear shops
	
	class YourShopClass - Used as a param for the call, basically the shop you want to display
	{
		conditionToAccess - STRING - Condition that must return either true or false, if true the player will have access to the shop
		
		class ShopCategory - Shop category, can only be Glasses/Headgear/Uniform/Vest/Backpack/MissileLauncher/RocketLauncher/Handgun/AssaultRifle/MachineGun/SubmachineGun/SniperRifle
		{
			content - ARRAY OF ARRAYS - Shop content
			|- 0 - STRING - Classname
			|- 1 - INTEGER - Price
			|- 2 - STRING - Condition that must return either true or false, if true the item appears in the list else no
		};
	};
*/

class HG_DefaultShop // HG_DefaultShop is just a placeholder for testing purposes, you can delete it completely and make your own
{
	conditionToAccess = "true"; // Example: "(playerSide in [west,independent]) AND ((rank player) isEqualTo 'COLONEL')"
	
	class Glasses
	{
		displayName = "$STR_HG_SHOP_FACEWEARS";
		content[] =
		{
			{"CUP_G_ESS_BLK_Facewrap_Black",500,"true"},
			{"CUP_G_PMC_Facewrap_Tropical_Glasses_Dark_Headset",500,"true"},
			{"Mask_M50",5000,"true"},
			{"rhsusf_shemagh2_grn",500,"true"},
			{"rhs_balaclava",750,"true"},
			{"CUP_RUS_Balaclava_blk",750,"true"},
			{"CUP_G_ESS_BLK_Scarf_Face_Red",650,"true"},
			{"rhs_scarf",500,"true"},
			{"rvg_bandanaAvi_1",450,"true"},
			{"CUP_RUS_Balaclava_emr",750,"true"}
		};
	};
	
	class Headgear
	{
		displayName = "$STR_HG_SHOP_HEADGEARS";
		content[] =
		{
			{"rhsusf_ach_bare_tan",5500,"true"},
			{"CUP_H_RUS_K6_3_Shield_Down_khaki",7500,"true"},
			{"CUP_H_CZ_Helmet09",5500,"true"},
			{"CUP_H_RUS_6B47_SF",5500,"true"},
			{"CUP_H_USArmy_ECH_GCOVEREDMARPAT_des",5000,"true"},
			{"CUP_H_LWHv2_MARPAT",5000,"true"},
			{"CUP_H_Ger_M92_Cover_GG_CB",5200,"true"},
			{"rhs_6b7_1m_bala1_flora",5870,"true"},
			{"CUP_H_BAF_MTP_Mk7",5550,"true"},
			{"CUP_H_RUS_Altyn_Goggles_black",5500,"true"},
			{"CUP_H_RUS_Balaclava_Ratnik_Headphones",1970,"true"},
			{"CUP_H_PMC_Beanie_Headphones_Khaki",1900,"true"},
			{"CUP_H_CZ_Helmet02",5600,"true"},
			{"rhs_6b47",5800,"true"},
			{"CUP_H_FR_Boonie_DES",500,"true"}
			
			
	    };
	};
	
	class Uniform
	{
		displayName = "$STR_HG_SHOP_UNIFORMS";
		content[] =
		{
		    {"CUP_U_B_CZ_WDL_Kneepads",1250,"true"},
			{"CUP_U_O_RUS_VSR93_worn_gloves_MSV",1350,"true"},
			{"CUP_U_B_CDF_FST_1",1200,"true"},
			{"CUP_U_CRYE_BLK_RUS_Roll",1250,"true"},
			{"CUP_U_O_RUS_Gorka_Partizan_A_gloves_kneepads",1250,"true"},
			{"CUP_U_B_CZ_DST_NoKneepads",1300,"true"},
			{"CUP_U_B_CZ_WDL_NoKneepads",1300,"true"},
			{"CUP_U_O_RUS_EMR_gloves_pads",1450,"true"},
			{"CUP_U_B_BAF_MTP_UBACSLONGKNEE_Gloves",1300,"true"},
			{"CUP_U_O_CHDKZ_Lopotev",1300,"true"},
			{"CUP_U_O_CHDKZ_Kam_01",1200,"true"},
			{"CUP_U_B_GER_Fleck_Crye",1400,"true"},
			{"CUP_U_B_GER_Crye",1400,"true"},
			{"CUP_U_I_GUE_Flecktarn3",1250,"true"},
			{"rhs_uniform_acu_ucp",1350,"true"},
			{"rhs_uniform_vdv_emr",1350,"true"},
			{"CUP_U_B_CDF_DST_1",1250,"true"},
			{"CUP_I_B_PMC_Unit_17",1400,"true"},
			{"CUP_I_B_PMC_Unit_15",1400,"true"},
			{"CUP_I_B_PMC_Unit_40",1400,"true"},
			{"CUP_I_B_PMC_Unit_37",1400,"true"},
			{"CUP_I_B_PMC_Unit_35",1400,"true"},
			{"CUP_I_B_PMC_Unit_38",1400,"true"},
			{"CUP_I_B_PMC_Unit_19",1400,"true"},
			{"CUP_I_B_PMC_Unit_24",1400,"true"},
			{"CUP_I_B_PMC_Unit_9",1400,"true"},

			{"CUP_U_B_BAF_MTP_UBACSROLLED",1400,"true"},
			{"CUP_U_CRYEG3_V1",1400,"true"},
			{"CUP_U_CRYEG3_V2",1400,"true"},
			{"CUP_U_CRYE_RGR_US_Roll",1400,"true"},
			{"CUP_U_CRYE_TAN_US_Roll",1400,"true"},
			{"CUP_U_CRYE_TAN_US_Full",1400,"true"},
			{"CUP_U_B_GER_Crye2",1400,"true"},
			{"CUP_U_B_GER_Fleck_Crye2",1400,"true"},
			{"CUP_U_B_GER_Fleck_Crye",1400,"true"},	
		};
	};
	
	class Vest
	{
		displayName = "$STR_HG_SHOP_VESTS";
		content[] =
		{
		    {"CUP_V_O_SLA_6B3_4_WDL",6850,"true"},
			{"CUP_V_RUS_6B3_3",7200,"true"},
			{"CUP_V_RUS_6B45_1",7300,"true"},
			{"CUP_V_CZ_vest04",7700,"true"},
			{"CUP_V_B_BAF_MTP_Osprey_Mk4_Rifleman",8200,"true"},
			{"CUP_V_B_Ciras_MCam",7800,"true"},
			{"CUP_V_PMC_CIRAS_OD_Veh",7400,"true"},
			{"CUP_V_B_JPC_OD_Light",7500,"true"},
			{"CUP_V_B_RRV_Scout",6700,"true"},
			{"CUP_V_RUS_Smersh_1",1700,"true"},
			{"rhsusf_spcs_ucp",7400,"true"},
			{"CUP_V_B_Interceptor_Rifleman_M81",7550,"true"},
			{"CUP_V_B_GER_PVest_Fleck_RFL",7750,"true"},
			{"V_Press_F",3300,"true"},
			{"rhs_6sh92",7500,"true"},
			{"rhs_6b23_6sh116",7250,"true"},
			{"CUP_V_OI_TKI_Jacket2_04",1900,"true"},
			{"CUP_V_CDF_6B3_1_Green",6100,"true"},
			{"CUP_V_O_Ins_Carrier_Rig_MG",2100,"true"},
			{"CUP_V_O_Ins_Carrier_Rig",2100,"true"},
			{"CUP_V_OI_TKI_Jacket4_06",2100,"true"},
			{"CUP_V_OI_TKI_Jacket3_01",2800,"true"},
			{"CUP_V_O_SLA_Carrier_Belt02",2950,"true"},
			{"CUP_V_OI_TKI_Jacket2_05",2750,"true"},
			{"rhsusf_mbav_rifleman",8200,"true"},
			{"CUP_V_B_Delta_2",7600,"true"},
			{"CUP_V_CPC_weaponsbelt_mc",7500,"true"},
			{"rhs_6b13_EMR",7550,"true"},
			{"rhs_6b23_6sh92_vog_headset",7500,"true"},
			{"CUP_V_B_Interceptor_Rifleman",6900,"true"},
			{"CUP_V_JPC_medicalbelt_rngr",6750,"true"},
			{"CUP_V_O_TK_Vest_1",7000,"true"},
			{"CUP_V_B_MTV_PistolBlack",8550,"true"},
			{"rhsusf_spcs_ocp_teamleader",8500,"true"},
			{"CUP_V_B_Ciras_Olive",8250,"true"},
			{"CUP_V_B_GER_Armatus_BB_Fleck",7750,"true"},
			{"CUP_V_MBSS_PACA_Green",7200,"true"},
			{"CUP_V_B_Armatus_MCam",7200,"true"},
			{"CUP_V_B_GER_Armatus_BB_Fleck",7750,"true"},
			{"CUP_V_B_GER_Armatus_BB_Trop",7750,"true"}

		};
	};
	
	class Backpack
	{
		displayName = "$STR_HG_SHOP_BACKPACKS";
		content[] =
		{
			{"CUP_B_GER_Pack_Flecktarn",5300,"true"},
			{"CUP_B_GER_Pack_Tropentarn",5300,"true"},
			{"CUP_B_US_IIID_OEFCP",6350,"true"},
			{"B_AssaultPack_cbr",4750,"true"},
			{"CUP_B_HikingPack_Civ",4800,"true"},
			{"CUP_B_TK_Medic_Desert",4650,"true"},
			{"CUP_O_RUS_Patrol_bag_Green",4775,"true"},
			{"rhsusf_assault_eagleaiii_ocp",4850,"true"},
			{"rhs_assault_umbts",4850,"true"},
			{"CUP_B_ACRScout_m95",4650,"true"},
			{"rhs_sidor",4500,"true"},
			{"CUP_B_Motherlode_MTP",5250,"true"},
			{"CUP_B_ACRPara_m95",6500,"true"},
			{"rhsusf_assault_eagleaiii_coy",4850,"true"},
			{"CUP_B_AlicePack_OD",7000,"true"},
			{"CUP_B_ACRPara_dpm",6500,"true"},
			{"CUP_B_AlicePack_Bedroll",7000,"true"},
			{"rhs_medic_bag",3000,"true"},
			{"CUP_B_RUS_Backpack",6000,"true"},
			{"B_Kitbag_mcamo",6350,"true"}
		};
	};

	
	class RocketLauncher
	{
		displayName = "$STR_HG_SHOP_ROCKET_LAUNCHER";
		content[] =
		{
			{"rhs_weap_rpg7",15750,"true"},
			{"CUP_launch_M136",14000,"true"},
			{"rhs_weap_rpg18",13500,"true"},
		};
	};
	
	class Handgun
	{
		displayName = "$STR_HG_SHOP_HANDGUN";
		content[] =
		{
		
			{"CUP_hgun_M9",2500,"true"},
			{"CUP_hgun_Colt1911",2400,"true"},
			{"CUP_hgun_Phantom",2500,"true"},
			{"CUP_hgun_Deagle",2500,"true"},
			{"CUP_hgun_PMM",2500,"true"},
			{"CUP_hgun_Compact",2500,"true"},
			{"CUP_hgun_M17_Black",2500,"true"},
			{"CUP_hgun_Glock17_tan",2600,"true"},
			{"CUP_hgun_Glock17",2600,"true"}
			
		};
	};
	
	class AssaultRifle
	{
		displayName = "$STR_HG_SHOP_ASSAULT_RIFLE";
		content[] =
		{
			{"CUP_arifle_L85A2_G",8500,"true"},
			{"CUP_arifle_G36C",8700,"true"},
			{"CUP_Famas_F1",8500,"true"},
			{"CUP_arifle_AUG_A1",8500,"true"},
			{"CUP_arifle_AK103_railed",8750,"true"},
			{"CUP_arifle_Mk16_STD_SFG",12500,"true"},
			{"rhs_weap_m4_carryhandle",8500,"true"},
			{"CUP_arifle_CZ805_A1",8500,"true"},
			{"CUP_arifle_AKS74",8200,"true"},
			{"CUP_arifle_AK47_Early",7800,"true"},
			{"CUP_arifle_AK74M_GL_camo",8250,"true"},
			{"CUP_arifle_ACRC_blk_556",8450,"true"},
			{"CUP_arifle_AK47",7850,"true"},
			{"CUP_arifle_AKS74_Early",7975,"true"},
			{"rhs_weap_aks74n",8125,"true"},
			{"rhs_weap_akms_gp25",7350,"true"},
			{"rhs_weap_ak74mr",8950,"true"},
			{"CUP_arifle_AK74M",8350,"true"},
			{"CUP_arifle_AKS74U_railed",8490,"true"},
			{"rhs_weap_M590_8RD",8150,"true"},
			{"rhs_weap_akm",8100,"true"},
			{"rhs_weap_aks74u",8222,"true"},
			{"rhs_weap_akms",8200,"true"},
			{"CUP_arifle_AK74M_top_rail",8600,"true"},
			{"CUP_arifle_FNFAL5061_wooden",7600,"true"},
			{"rhs_weap_mk17_CQC",9000,"true"},
			{"rhs_weap_mk18",8950,"true"},
			{"rhs_weap_mk18_KAC_bk",8950,"true"},
			{"rhs_weap_m16a4_carryhandle",8150,"true"},
			{"rhs_weap_hk416d10",8450,"true"},
			{"rhs_weap_akms",8200,"true"},
			{"rhs_weap_ak103_zenitco01_b33",8400,"true"}





			
		
		};
	};
	
	class MachineGun
	{
		displayName = "$STR_HG_SHOP_MACHINE_GUN";
		content[] =
		{
			{"CUP_lmg_m249_pip1",15000,"true"},
			{"CUP_lmg_Mk48",15000,"true"},
			{"CUP_lmg_PKM",14000,"true"},
			{"CUP_arifle_RPK74",12000,"true"},
			{"CUP_lmg_Pecheneg_B50_vfg",16000,"true"}
		};
	};
	

	class SubmachineGun
	{
		displayName = "$STR_HG_SHOP_SUB_MACHINE_GUN";
		content[] =
		{
			{"CUP_smg_MP7",6500,"true"},
			{"CUP_smg_p90_black",5400,"true"},
			{"CUP_smg_MP5A5",5700,"true"},
			{"CUP_arifle_OTS14_GROZA_762",5500,"true"},
			{"rhsusf_weap_MP7A2_desert",6500,"true"},
			{"rhsusf_weap_MP7A2",6500,"true"},
			{"CUP_arifle_AS_VAL_top_rail",6200,"true"},
			{"CUP_smg_bizon",7000,"true"},
			{"CUP_CZ_BREN2_762_14_Tan",6400,"true"},
			{"rhs_weap_aks74u",7200,"true"},
			{"rhs_weap_vss_grip",7600,"true"},
			{"CUP_arifle_X95_Grippod",7400,"true"},
			{"CUP_smg_vityaz",5600,"true"}
		};
	};
	
	class SniperRifle
	{
		displayName = "$STR_HG_SHOP_SNIPER_RIFLE";
		content[] =
		{
			{"CUP_srifle_M14",4850,"true"},
			{"CUP_srifle_Mosin_Nagant",4900,"true"},
			{"CUP_srifle_M24_wdl",6900,"true"},
			{"CUP_srifle_AWM_wdl",6100,"true"},
			{"CUP_srifle_M40A3",6200,"true"},
			{"CUP_SKS",5150,"true"},
			{"rhs_weap_m14ebrri",5000,"true"},
			{"CUP_srifle_m110_kac_black",5000,"true"}
		};
	};
};
