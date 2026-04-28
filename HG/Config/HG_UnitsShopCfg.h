/*
    Author - HoverGuy
	© All Fucks Reserved
	Website - http://www.sunrise-production.com

    Defines available units shops

	class YourShopClass - Used as a param for the call, basically the shop you want to display
	{
		conditionToAccess - STRING - Condition that must return either true or false, if true the player will have access to the shop
		spawnPosition - STRING - Marker name

		class UnitClassname
		{
			displayName - STRING - Unit display name
			rank - STRING - Unit rank, can be PRIVATE/CORPORAL/SERGEANT/LIEUTENANT/CAPTAIN/MAJOR/COLONEL
			cost - INTEGER - Unit cost in money, -1 means free
			unit - STRING - Has to be an existing class from CfgVehicles of the same player side (B_Soldier_F, O_Soldier_F etc...)

			class Loadout - Unit loadout, follows this format https://community.bistudio.com/wiki/getUnitLoadout
			{
				uniformClass - STRING - Uniform classname
				backpack - STRING - Backpack classname
				linkedItems - ARRAY OF STRING - Linked items classnames
				weapons - ARRAY OF STRING - Primary/secondary/handgun classnames
				items - ARRAY OF STRING - Items classnames
				magazines - ARRAY OF STRING - Magazines classnames
			};
		};
	};
*/
class HG_MercShopACP // HG_DefaultShop is just a placeholder for testing purposes, you can delete it completely and make your own
{
    conditionToAccess = "true"; // Example: "true" OR "(playerSide in [west,independent]) AND ((rank player) isEqualTo 'COLONEL')"
	spawnPosition = "units_spawn_acp";

	class Rifleman
	{
		displayName = "Rifleman";
		rank = "PRIVATE";
		cost = 2500;
		unit = "O_G_Survivor_F";

		class Loadout
		{
			uniformClass = "rhs_uniform_gorka_r_y_gloves";
			backpack = "";
			weapons[] = {"rhs_weap_aks74n_2","Throw","Put"};
			magazines[] = {"rhs_30Rnd_545x39_7N6M_plum_AK","rhs_30Rnd_545x39_7N6M_plum_AK","rhs_30Rnd_545x39_7N6M_plum_AK","rhs_30Rnd_545x39_7N6M_plum_AK","rhs_30Rnd_545x39_7N6M_plum_AK","rhs_30Rnd_545x39_7N6M_plum_AK","rhs_30Rnd_545x39_7N6M_plum_AK","rhs_30Rnd_545x39_7N6M_plum_AK","rhs_30Rnd_545x39_7N6M_plum_AK","rhs_30Rnd_545x39_7N6M_plum_AK","rhs_30Rnd_545x39_7N6M_plum_AK","rhs_30Rnd_545x39_7N6M_plum_AK","rhs_30Rnd_545x39_7N6M_plum_AK","rhs_30Rnd_545x39_7N6M_plum_AK","rhs_30Rnd_545x39_7N6M_plum_AK","rhs_30Rnd_545x39_7N6M_plum_AK","rhs_30Rnd_545x39_7N6M_plum_AK"};
			items[] = {"FirstAidKit","FirstAidKit","FirstAidKit","FirstAidKit"};
			linkedItems[] = {"rhs_lifchik_vog","rhs_6b28_green_bala","Mask_M40_OD"};

		};
	};


	class Machinegunner
	{
		displayName = "Machinegunner";
		rank = "PRIVATE";
		cost = 3750;
		unit = "O_G_Survivor_F";

		class Loadout
		{
			uniformClass = "rhs_uniform_gorka_r_y_gloves";
			backpack = "rhs_rd54";
			weapons[] = {"rhs_weap_pkm","Throw","Put"};
			magazines[] = {"rhs_100Rnd_762x54mmR","rhs_100Rnd_762x54mmR_green","CUP_HandGrenade_M67","CUP_HandGrenade_M67","CUP_HandGrenade_M67","CUP_HandGrenade_M67","CUP_100Rnd_TE4_LRT4_762x54_PK_Tracer_Yellow_M","CUP_100Rnd_TE4_LRT4_762x54_PK_Tracer_Yellow_M","CUP_100Rnd_TE4_LRT4_762x54_PK_Tracer_Yellow_M","CUP_100Rnd_TE4_LRT4_762x54_PK_Tracer_Yellow_M","CUP_100Rnd_TE4_LRT4_762x54_PK_Tracer_Yellow_M"};
			items[] = {"FirstAidKit","FirstAidKit","FirstAidKit","FirstAidKit"};
			linkedItems[] = {"rhs_lifchik_vog","rhs_6b27m_ML_ess_bala","NeckTight_TanCLR"};

		};
	};

    class CQBRifleman
    {
        displayName = "Raider";
        rank = "PRIVATE";
        cost = 2300;
        unit = "O_G_Survivor_F";

        class Loadout
        {
            uniformClass = "rhs_uniform_gorka_r_y_gloves";
            backpack = "rvg_legstrappack_2";
            weapons[] = {"CUP_smg_vityaz","Throw","Put"};
            magazines[] = {"CUP_30Rnd_9x19AP_Vityaz","CUP_30Rnd_9x19AP_Vityaz","CUP_30Rnd_9x19AP_Vityaz","CUP_HandGrenade_M67","CUP_HandGrenade_M67","CUP_HandGrenade_M67","CUP_HandGrenade_M67","CUP_30Rnd_9x19AP_Vityaz","CUP_30Rnd_9x19AP_Vityaz","CUP_30Rnd_9x19AP_Vityaz","CUP_30Rnd_9x19AP_Vityaz","CUP_30Rnd_9x19AP_Vityaz","CUP_30Rnd_9x19AP_Vityaz","CUP_10Rnd_9x19_Saiga9"};
            items[] = {"FirstAidKit","FirstAidKit","FirstAidKit","FirstAidKit"};
            linkedItems[] = {"rhs_lifchik_light","CUP_H_FR_ECH","CUP_G_Scarf_Face_Red"};

        };
    };

    class Officer
    {
        displayName = "Mercenary";
        rank = "PRIVATE";
        cost = 4500;
        unit = "O_G_Survivor_F";

        class Loadout
        {
            uniformClass = "rhs_uniform_gorka_r_y_gloves";
            backpack = "rvg_legstrappack_2";
            weapons[] = {"CUP_smg_vityaz","Throw","Put"};
            magazines[] = {"CUP_30Rnd_9x19AP_Vityaz","CUP_30Rnd_9x19AP_Vityaz","CUP_30Rnd_9x19AP_Vityaz","CUP_HandGrenade_M67","CUP_HandGrenade_M67","CUP_HandGrenade_M67","CUP_HandGrenade_M67","CUP_30Rnd_9x19AP_Vityaz","CUP_30Rnd_9x19AP_Vityaz","CUP_30Rnd_9x19AP_Vityaz","CUP_30Rnd_9x19AP_Vityaz","CUP_30Rnd_9x19AP_Vityaz","CUP_30Rnd_9x19AP_Vityaz","CUP_10Rnd_9x19_Saiga9"};
            items[] = {"FirstAidKit","FirstAidKit","FirstAidKit","FirstAidKit"};
            linkedItems[] = {"rhs_lifchik_light","CUP_H_FR_ECH","CUP_G_Scarf_Face_Red"};

        };
    };

};










class HG_MercShopFIA // HG_DefaultShop is just a placeholder for testing purposes, you can delete it completely and make your own
{
    conditionToAccess = "true"; // Example: "true" OR "(playerSide in [west,independent]) AND ((rank player) isEqualTo 'COLONEL')"
	spawnPosition = "units_spawn_fia";

	class Rifleman
	{
		displayName = "Rifleman";
		rank = "PRIVATE";
		cost = 2500;
		unit = "I_Survivor_F";

		class Loadout
		{
            uniformClass = "CUP_U_B_BDUv2_gloves_dirty_Alpenflage";
            backpack = "CUP_B_RUS_Backpack";
            weapons[] = {"CUP_arifle_G3A3_modern_ris_black","Throw","Put"};
            magazines[] = {"CUP_20Rnd_762x51_G3","CUP_20Rnd_762x51_G3","CUP_20Rnd_TE1_Red_Tracer_762x51_G3","CUP_20Rnd_TE1_Red_Tracer_762x51_G3","CUP_20Rnd_TE1_Red_Tracer_762x51_G3","CUP_20Rnd_TE1_Red_Tracer_762x51_G3","CUP_20Rnd_TE1_Red_Tracer_762x51_G3","CUP_20Rnd_TE1_Red_Tracer_762x51_G3","CUP_20Rnd_TE1_Red_Tracer_762x51_G3","CUP_20Rnd_TE1_Red_Tracer_762x51_G3","CUP_20Rnd_TE1_Red_Tracer_762x51_G3","CUP_20Rnd_TE1_Red_Tracer_762x51_G3","CUP_20Rnd_TE1_Red_Tracer_762x51_G3","CUP_20Rnd_TE1_Red_Tracer_762x51_G3","CUP_20Rnd_TE1_Red_Tracer_762x51_G3","CUP_20Rnd_TE1_Red_Tracer_762x51_G3","CUP_20Rnd_TE1_Red_Tracer_762x51_G3","CUP_20Rnd_TE1_Red_Tracer_762x51_G3","CUP_20Rnd_TE1_Red_Tracer_762x51_G3","CUP_20Rnd_TE1_Red_Tracer_762x51_G3","CUP_20Rnd_TE1_Red_Tracer_762x51_G3"};
            items[] = {"FirstAidKit","FirstAidKit","FirstAidKit","FirstAidKit","FirstAidKit","FirstAidKit","FirstAidKit","FirstAidKit","FirstAidKit"};
            linkedItems[] = {"rhs_chicom","CUP_H_US_BOONIE_Alpenflage","rvg_balaclava_5"};

		};
	};


	class Machinegunner
	{
		displayName = "Machinegunner";
		rank = "PRIVATE";
		cost = 3750;
		unit = "I_Survivor_F";

		class Loadout
		{
            uniformClass = "CUP_U_B_BDUv2_gloves_dirty_Alpenflage";
            backpack = "CUP_B_USMC_AssaultPack";
            weapons[] = {"rhs_weap_rpk74m","Throw","Put"};
            magazines[] = {"rhs_45Rnd_545X39_7N6M_AK","rhs_45Rnd_545X39_7N6M_AK","rhs_45Rnd_545X39_7N6M_AK","rhs_45Rnd_545X39_7N6M_AK","rhs_45Rnd_545X39_7N6_AK","rhs_45Rnd_545X39_7N6_AK","rhs_45Rnd_545X39_7N6_AK","rhs_45Rnd_545X39_7N6_AK","rhs_45Rnd_545X39_7N6_AK","rhs_45Rnd_545X39_7N6_AK","rhs_45Rnd_545X39_7N6_AK","rhs_45Rnd_545X39_7N6_AK","rhs_45Rnd_545X39_7N6_AK","rhs_45Rnd_545X39_7N6_AK","rhs_45Rnd_545X39_7N6_AK","rhs_45Rnd_545X39_7N6_AK","rhs_45Rnd_545X39_7N6_AK","rhs_45Rnd_545X39_7N6_AK","rhs_45Rnd_545X39_7N6_AK","rhs_45Rnd_545X39_7N6_AK","rhs_45Rnd_545X39_7N6_AK"};
            items[] = {"FirstAidKit","FirstAidKit","FirstAidKit","FirstAidKit","FirstAidKit","FirstAidKit","FirstAidKit"};
            linkedItems[] = {"CUP_V_O_Ins_Carrier_Rig_MG","CUP_H_BAF_PARA_PRROVER_BERET","CUP_G_Scarf_Face_Red"};


		};
	};

    class CQBRifleman
    {
        displayName = "Raider";
        rank = "PRIVATE";
        cost = 2300;
        unit = "I_Survivor_F";

        class Loadout
        {
            uniformClass = "CUP_U_B_BDUv2_gloves_dirty_Alpenflage";
            backpack = "CUP_B_USMC_MOLLE";
            weapons[] = {"CUP_smg_MP5A5","Throw","Put"};
            magazines[] = {"CUP_30Rnd_9x19_MP5","CUP_30Rnd_9x19_MP5","CUP_30Rnd_9x19_MP5","CUP_30Rnd_9x19_MP5","CUP_30Rnd_9x19_MP5","CUP_30Rnd_9x19_MP5","CUP_30Rnd_9x19_MP5","CUP_30Rnd_9x19_MP5","CUP_30Rnd_9x19_MP5","CUP_30Rnd_9x19_MP5","CUP_30Rnd_9x19_MP5","CUP_30Rnd_9x19_MP5","CUP_30Rnd_9x19_MP5","CUP_30Rnd_9x19_MP5","CUP_30Rnd_9x19_MP5","CUP_30Rnd_9x19_MP5","CUP_30Rnd_9x19_MP5","CUP_30Rnd_9x19_MP5","CUP_30Rnd_9x19_MP5","CUP_30Rnd_9x19_MP5","CUP_30Rnd_9x19_MP5","CUP_30Rnd_9x19_MP5","CUP_30Rnd_9x19_MP5","CUP_30Rnd_9x19_MP5","CUP_30Rnd_9x19_MP5","CUP_30Rnd_9x19_MP5","CUP_30Rnd_9x19_MP5"};
            items[] = {"FirstAidKit","FirstAidKit","FirstAidKit","FirstAidKit","FirstAidKit","FirstAidKit","FirstAidKit"};
            linkedItems[] = {"CUP_V_B_ALICE","CUP_H_LWHv2_OD_comms","CUP_G_ESS_BLK_Scarf_Face_Grn"};


        };
    };

    class Officer
    {
        displayName = "Mercenary";
        rank = "PRIVATE";
        cost = 4500;
        unit = "I_Survivor_F";

        class Loadout
        {
            uniformClass = "CUP_U_B_BDUv2_roll_gloves_dirty_Alpenflage";
            backpack = "CUP_B_USMC_MOLLE";
            weapons[] = {"CUP_arifle_L85A2_NG","Throw","Put"};
            magazines[] = {"CUP_30Rnd_556x45_Stanag_L85","CUP_30Rnd_556x45_Stanag_L85","CUP_30Rnd_556x45_Stanag_L85","CUP_30Rnd_556x45_Stanag_L85"};
            items[] = {"FirstAidKit","FirstAidKit","FirstAidKit","FirstAidKit","FirstAidKit","FirstAidKit","FirstAidKit"};
            linkedItems[] = {"CUP_V_B_ALICE","CUP_H_LWHv2_OD_comms","CUP_G_ESS_BLK_Scarf_Face_Grn"};
        };
    };

};

















class HG_MercShopScavs // HG_DefaultShop is just a placeholder for testing purposes, you can delete it completely and make your own
{
    conditionToAccess = "true"; // Example: "true" OR "(playerSide in [west,independent]) AND ((rank player) isEqualTo 'COLONEL')"
	spawnPosition = "units_spawn_scav";

	class Rifleman
	{
		displayName = "Rifleman";
		rank = "PRIVATE";
		cost = 2500;
		unit = "B_Survivor_F";

		class Loadout
		{
            uniformClass = "CUP_U_O_CHDKZ_Lopotev";
            backpack = "B_CivilianBackpack_01_Everyday_Black_F";
            weapons[] = {"CUP_arifle_AKM","Throw","Put"};
            magazines[] = {"CUP_30Rnd_762x39_AK47_bakelite_M","CUP_30Rnd_762x39_AK47_bakelite_M","CUP_30Rnd_762x39_AK47_bakelite_M","CUP_30Rnd_762x39_AK47_bakelite_M","CUP_30Rnd_762x39_AK47_bakelite_M","CUP_30Rnd_762x39_AK47_bakelite_M","CUP_30Rnd_762x39_AK47_bakelite_M","CUP_30Rnd_762x39_AK47_bakelite_M","CUP_30Rnd_762x39_AK47_bakelite_M","CUP_30Rnd_762x39_AK47_bakelite_M","CUP_30Rnd_762x39_AK47_bakelite_M","CUP_30Rnd_762x39_AK47_bakelite_M","CUP_30Rnd_762x39_AK47_bakelite_M","CUP_30Rnd_762x39_AK47_bakelite_M","CUP_30Rnd_762x39_AK47_bakelite_M","CUP_30Rnd_762x39_AK47_bakelite_M","CUP_30Rnd_762x39_AK47_bakelite_M","CUP_30Rnd_762x39_AK47_bakelite_M","CUP_30Rnd_762x39_AK47_bakelite_M","CUP_30Rnd_762x39_AK47_bakelite_M","CUP_30Rnd_762x39_AK47_bakelite_M","CUP_30Rnd_762x39_AK47_bakelite_M","CUP_30Rnd_762x39_AK47_bakelite_M","CUP_30Rnd_762x39_AK47_bakelite_M","CUP_30Rnd_762x39_AK47_bakelite_M","CUP_30Rnd_762x39_AK47_bakelite_M","CUP_30Rnd_762x39_AK47_bakelite_M","CUP_30Rnd_762x39_AK47_bakelite_M","CUP_30Rnd_762x39_AK47_bakelite_M","CUP_30Rnd_762x39_AK47_bakelite_M","CUP_30Rnd_762x39_AK47_bakelite_M"};
            items[] = {"FirstAidKit","FirstAidKit","FirstAidKit","FirstAidKit","FirstAidKit","FirstAidKit","FirstAidKit","FirstAidKit","FirstAidKit","FirstAidKit","FirstAidKit","FirstAidKit"};
            linkedItems[] = {"rhs_6sh92_digi_vog_headset","rhs_6b47_6m2","rhsusf_oakley_goggles_ylw"};
		};
	};


	class Machinegunner
	{
		displayName = "Machinegunner";
		rank = "PRIVATE";
		cost = 3750;
		unit = "B_Survivor_F";

		class Loadout
		{
            uniformClass = "rvg_survivor_1";
            backpack = "rvg_carryall_1";
            weapons[] = {"CUP_arifle_RPK74_top_rail","Throw","Put"};
            magazines[] = {"CUP_75Rnd_TE4_LRT4_Green_Tracer_762x39_RPK_M","CUP_75Rnd_TE4_LRT4_Green_Tracer_762x39_RPK_M","rhs_75Rnd_762x39mm","rhs_75Rnd_762x39mm","rhs_75Rnd_762x39mm","rhs_75Rnd_762x39mm","rhs_75Rnd_762x39mm","rhs_75Rnd_762x39mm","rhs_75Rnd_762x39mm","rhs_75Rnd_762x39mm","rhs_75Rnd_762x39mm","rhs_75Rnd_762x39mm","rhs_75Rnd_762x39mm"};
            items[] = {"FirstAidKit","FirstAidKit","FirstAidKit"};
            linkedItems[] = {"CUP_V_B_RRV_MG","CUP_H_SLA_BeretRed","Mask_M40"};
		};
	};

    class CQBRifleman
    {
        displayName = "Raider";
        rank = "PRIVATE";
        cost = 2300;
        unit = "B_Survivor_F";

        class Loadout
        {
            uniformClass = "CUP_U_I_GUE_Anorak_03";
            backpack = "";
            weapons[] = {"CUP_arifle_Sa58RIS1","Throw","Put"};
            magazines[] = {"CUP_30Rnd_Sa58_M","CUP_30Rnd_Sa58_M","CUP_30Rnd_Sa58_M","CUP_30Rnd_Sa58_M","CUP_30Rnd_Sa58_M","CUP_30Rnd_Sa58_M","CUP_30Rnd_Sa58_M","CUP_30Rnd_Sa58_M","CUP_30Rnd_Sa58_M","CUP_30Rnd_Sa58_M","CUP_30Rnd_Sa58_M","CUP_30Rnd_Sa58_M","CUP_30Rnd_Sa58_M","CUP_30Rnd_Sa58_M","CUP_30Rnd_Sa58_M","CUP_30Rnd_Sa58_M","CUP_30Rnd_Sa58_M","CUP_30Rnd_Sa58_M","CUP_30Rnd_Sa58_M","CUP_30Rnd_Sa58_M"};
            items[] = {"FirstAidKit","FirstAidKit","FirstAidKit"};
            linkedItems[] = {"CUP_V_O_SLA_M23_1_OD","CUP_H_SLA_Helmet_OD_worn","Mask_M40_OD"};



        };
    };

    class Officer
    {
        displayName = "Mercenary";
        rank = "PRIVATE";
        cost = 4500;
        unit = "B_Survivor_F";

        class Loadout
        {
            uniformClass = "CUP_I_B_PARA_Unit_4";
            backpack = "";
            weapons[] = {"CUP_arifle_L85A2_NG","Throw","Put"};
            magazines[] = {"CUP_30Rnd_556x45_Stanag_L85","CUP_30Rnd_556x45_Stanag_L85","CUP_30Rnd_556x45_Stanag_L85","30Rnd_556x45_Stanag_green","30Rnd_556x45_Stanag_green","30Rnd_556x45_Stanag_green","30Rnd_556x45_Stanag_green","30Rnd_556x45_Stanag_green","30Rnd_556x45_Stanag_green","30Rnd_556x45_Stanag_green","30Rnd_556x45_Stanag_green","30Rnd_556x45_Stanag_green","30Rnd_556x45_Stanag_green","30Rnd_556x45_Stanag_green","30Rnd_556x45_Stanag_green","30Rnd_556x45_Stanag_green","30Rnd_556x45_Stanag_green"};
            items[] = {"FirstAidKit","FirstAidKit","FirstAidKit"};
            linkedItems[] = {"CUP_V_CZ_NPP2006_co_black","CUP_H_SLA_Boonie_DES","rvg_balaclava_3"};

        };
    };

};
