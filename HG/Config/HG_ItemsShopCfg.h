/*
    Author - HoverGuy
	© All Fucks Reserved
	Website - http://www.sunrise-production.com

    Defines available items shops

	class YourShopClass - Used as a param for the call, basically the shop you want to display
	{
		conditionToAccess - STRING - Condition that must return either true or false, if true the player will have access to the shop

		class YourShopCategory - Shop category, can be whatever you want
		{
			displayName - STRING - Category display name
			items - ARRAY OF ARRAYS - Shop content
			|- 0 - STRING - Classname
			|- 1 - INTEGER - Price
			|- 2 - STRING - Condition that must return either true or false, if true the item appears in the list else no
		};
	};
*/

class HG_DefaultShop // HG_DefaultShop is just a placeholder for testing purposes, you can delete it completely and make your own
{
	conditionToAccess = "true"; // Example: "(playerSide in [west,independent]) AND ((rank player) isEqualTo 'COLONEL')"

	class Items
	{
	    displayName = "$STR_HG_SHOP_ITEMS";
		items[] =
		{
			{"FirstAidKit",750,"true"},
			{"Medikit",5000,"true"},
			{"ACE_fieldDressing",250,"true"},
			{"ACE_splint",250,"true"},
			{"ACE_packingBandage",350,"true"},
			{"ACE_bloodIV_250",750,"true"},
			{"rvg_guttingKnife",300,"true"},
			{"rvg_plasticBottlePurified",5000,"true"},
			{"rvg_rice",2500,"true"},
			{"rvg_beans",2500,"true"},
			{"rvg_Chicken_Meat_Cooked",3500,"true"},
			{"rvg_Sheep_Meat_Cooked",3500,"true"},
			{"rvg_Rabbit_Meat_Cooked",3500,"true"},
			{"rvg_Boar_Meat_Cooked",3500,"true"},
			{"rvg_sleepingBag_Blue",1500,"true"},
			{"rvg_bacon",3500,"true"},
			{"rvg_franta",3500,"true"},
			{"rvg_milk",2500,"true"},
			{"CUP_NVG_PVS15_black",1000,"true"},

		};
	};

	class Magazines
	{
	    displayName = "$STR_HG_SHOP_MAGAZINES";
		items[] =
		{
		    {"CUP_30Rnd_556x45_Stanag",1300,"true"},
			{"CUP_10Rnd_762x54_SVD_M",900,"true"},
			{"CUP_30Rnd_556x45_Stanag_Mk16",1350,"true"},
			{"CUP_40Rnd_46x30_MP7",1250,"true"},
			{"CUP_30Rnd_556x45_Stanag_Mk16_black",1300,"true"},
			{"CUP_20Rnd_762x51_DMR",1450,"true"},
			{"CUP_25Rnd_556x45_Famas",1300,"true"},
			{"CUP_30Rnd_556x45_G36_camo",1350,"true"},
			{"CUP_30Rnd_556x45_AUG",1350,"true"},
			{"CUP_30Rnd_545x39_AK_M",1350,"true"},
			{"CUP_20Rnd_762x51_FNFAL_M",1300,"true"},
			{"CUP_20Rnd_762x51_B_M110",1450,"true"},
			{"CUP_17Rnd_9x19_glock17",1100,"true"},
			{"CUP_5Rnd_762x54_Mosin_M",1450,"true"},
			{"CUP_7Rnd_45ACP_1911",1100,"true"},
			{"CUP_18Rnd_9x19_Phantom",1100,"true"},
			{"CUP_17Rnd_9x19_M17_Black",1100,"true"},
			{"CUP_30Rnd_762x39_AK47_M",1350,"true"},
			{"CUP_30Rnd_9x19AP_Vityaz",1250,"true"},
			{"CUP_30Rnd_9x19_MP5",1250,"true"},
			{"CUP_7Rnd_50AE_Deagle",1150,"true"},
			{"CUP_12Rnd_9x18_PMM_M",1250,"true"},
			{"50Rnd_570x28_SMG_03",1250,"true"},
			{"rhsusf_5Rnd_00Buck",1250,"true"},
			{"rhs_30Rnd_545x39_7N6M_plum_AK",1250,"true"},
			{"rhs_30Rnd_762x39mm_bakelite",1250,"true"},
			{"CUP_20Rnd_9x39_SP5_VSS_M",1100,"true"},
			{"CUP_64Rnd_9x19_Bizon_M",1300,"true"},
			{"CUP_10Rnd_762x39_SKS_M",1250,"true"},
			{"CUP_30Rnd_762x39_CZ807",1200,"true"},
			{"rhs_mag_20Rnd_SCAR_762x51_m80_ball",1150,"true"},
			{"rhs_mag_30Rnd_556x45_M855A1_Stanag",1150,"true"},
			{"CUP_30Rnd_556x45_X95",1250,"true"},
			{"rhs_mag_20Rnd_SCAR_762x51_m80_ball",1120,"true"},
			{"CUP_200Rnd_TE4_Red_Tracer_556x45_M249",2550,"true"},
			{"CUP_100Rnd_TE4_LRT4_White_Tracer_762x51_Belt_M",2550,"true"},
			{"CUP_75Rnd_TE4_LRT4_Green_Tracer_762x39_RPK_M",2450,"true"},
			{"CUP_100Rnd_TE4_LRT4_762x54_PK_Tracer_Green_M",2550,"true"},
			{"CUP_NLAW_M",4500,"true"},
			{"CUP_RPG18_M",4500,"true"},
			{"RPG32_HE_F",5500,"true"},
			{"RPG32_F",5000,"true"}

		};
	};

	class Scopes
	{
	    displayName = "$STR_HG_SHOP_SCOPES";
		items[] =
		{
			{"CUP_optic_PSO_1",1900,"true"},
			{"CUP_optic_MRad",1400,"true"},
			{"CUP_optic_TrijiconRx01_black",2600,"true"},
			{"CUP_optic_ACOG2",1600,"true"},
			{"rhsusf_acc_mrds_c",1400,"true"},
			{"CUP_optic_MicroT1",1500,"true"},
			{"CUP_optic_Elcan_SpecterDR_coyote",2700,"true"},
			{"CUP_optic_AC11704_Black",1600,"true"},
			{"rhsusf_acc_compm4",1400,"true"},
			{"rhsusf_acc_su230a_c",1500,"true"},
			{"cup_optic_microt1_low",1500,"true"},
			{"cup_optic_compm2_low",1500,"true"},
			{"rhsusf_acc_g33_xps3",1600,"true"},
			{"rhsusf_acc_eotech_xps3",1400,"true"},
			{"rhsusf_acc_acog2_usmc",1700,"true"},
			{"rhs_acc_pkas",1600,"true"},
			{"cup_optic_vortexrazor_uh1_black",1500,"true"},
			{"CUP_optic_LeupoldMk4_25x50_LRT",2200,"true"},
			{"rhsusf_acc_M8541",1500,"true"}
		};
	};

	class Grips
	{
	    displayName = "Grips";
		items[] =
		{
		    {"rhsusf_acc_grip2",900,"true"},
			{"rhsusf_acc_grip3",1000,"true"},
			{"rhs_acc_grip_ffg2",1500,"true"},
			{"rhsusf_acc_tdstubby_blk",950,"true"},
			{"rhsusf_acc_rvg_blk",950,"true"},
			{"rhsusf_acc_grip1",1100,"true"},
			{"rhsusf_acc_kac_grip",1200,"true"}
		};
	};

	class Suppressors
	{
	    displayName = "Muzzle Attachments";
		items[] =
		{
		    {"CUP_muzzle_snds_G36_black",2000,"true"},
			{"rhsusf_acc_nt4_black",2000,"true"},
			{"CUP_muzzle_snds_M16",2000,"true"},
			{"rhsusf_acc_rotex5_grey",2000,"true"},
			{"CUP_muzzle_mfsup_Flashhider_556x45_Black",1900,"true"},
			{"rhsusf_acc_SFMB556",2100,"true"},
			{"CUP_muzzle_mfsup_SCAR_L",2100,"true"}
		};
	};

	class Explosives
	{
	    displayName = "Explosives";
		items[] =
		{
		    {"CUP_IED_V4_M",7000,"true"},
			{"ClaymoreDirectionalMine_Remote_Mag",4000,"true"},
			{"SatchelCharge_Remote_Mag",9000,"true"},
			{"DemoCharge_Remote_Mag",8000,"true"},
			{"rhsusf_m112x4_mag",8000,"true"},
			{"rhsusf_m112_mag",4000,"true"},
			{"rhs_ec400_sand_mag",7000,"true"},
			{"rhs_ec200_sand_mag",6500,"true"}
		};
	};
};
