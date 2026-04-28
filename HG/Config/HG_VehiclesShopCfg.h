/*
    Author - HoverGuy
	© All Fucks Reserved
	Website - http://www.sunrise-production.com

    Defines available vehicle shops

	class YourShopClass - Used as a param for the call, basically the shop you want to display
	{
		conditionToAccess - STRING - Condition that must return either true or false, if true the player will have access to the shop

		class YourShopCategory - Shop category, can be whatever you want
		{
			displayName - STRING - Category display name
			vehicles - ARRAY OF ARRAYS - Shop content
			|- 0 - STRING - Classname
			|- 1 - INTEGER - Price
			|- 2 - STRING - Condition that must return either true or false, if true the vehicle appears in the list else no
			spawnPoints - ARRAY OF ARRAYS - Spawn positions (markers/positions)
			|- 0 - STRING - Display name in the dialog
			|- 1 - ARRAY OF MIXED - Markers/positions
		};
	};
*/

class HG_VehicleShopEast // HG_DefaultShop is just a placeholder for testing purposes, you can delete it completely and make your own
{
    conditionToAccess = "true"; // Example: "(playerSide in [west,independent]) AND ((rank player) isEqualTo 'COLONEL')"

    class Civilian
	{
	    displayName = "$STR_HG_SHOP_CIVILIAN";
		vehicles[] =
		{
		    {"C_SUV_01_F",8000,"true"};
			{"C_Van_02_transport_F",6000,"true"};
			{"C_Van_01_transport_F",6000,"true"};
			{"C_Offroad_01_F",7500,"true"};
			{"C_Offroad_02_unarmed_F",7300,"true"};
		};
	    spawnPoints[] =
		{
			{"$STR_HG_MARKER_1",{"vehicles_spawn_east"}}
		};
	};

	class Military
	{
	    displayName = "$STR_HG_SHOP_MILITARY";
		vehicles[] =
		{
		    {"rhs_tigr_msv",8500,"true"};
			{"rhs_kamaz5350_open_msv",6000,"true"};
			{"rhs_uaz_open_vdv",7500,"true"};
			{"rhs_uaz_vdv",7500,"true"};
			{"rhsusf_m1025_w",8600,"true"};
			{"rhsusf_m998_w_4dr",8600,"true"};
			{"rhsusf_m1151_m240_v2_usarmy_wd",9350,"true"};
			{"rhsusf_m1043_w_m2",9350,"true"};
			{"rhsusf_m1240a1_m2_uik_usarmy_wd",9350,"true"};
			{"rhsusf_M1232_usarmy_wd",8600,"true"};

	    };
		spawnPoints[] =
		{
			{"$STR_HG_MARKER_2",{"vehicles_spawn_east"}}
		};
	};
};


class HG_VehicleShopNorth // HG_DefaultShop is just a placeholder for testing purposes, you can delete it completely and make your own
{
    conditionToAccess = "true"; // Example: "(playerSide in [west,independent]) AND ((rank player) isEqualTo 'COLONEL')"

    class Civilian
	{
	    displayName = "$STR_HG_SHOP_CIVILIAN";
		vehicles[] =
		{
		    {"C_SUV_01_F",8000,"true"};
			{"C_Van_02_transport_F",6000,"true"};
			{"C_Van_01_transport_F",6000,"true"};
			{"C_Offroad_01_F",7500,"true"};
			{"C_Offroad_02_unarmed_F",7300,"true"};
		};
	    spawnPoints[] =
		{
			{"$STR_HG_MARKER_1",{"vehicles_spawn_north"}}
		};
	};

	class Military
	{
	    displayName = "$STR_HG_SHOP_MILITARY";
		vehicles[] =
		{
		    {"rhs_tigr_msv",8500,"true"};
			{"rhs_kamaz5350_open_msv",6000,"true"};
			{"rhs_uaz_open_vdv",7500,"true"};
			{"rhs_uaz_vdv",7500,"true"};
			{"rhsusf_m1025_w",8600,"true"};
			{"rhsusf_m998_w_4dr",8600,"true"};
			{"rhsusf_m1151_m240_v2_usarmy_wd",9350,"true"};
			{"rhsusf_m1043_w_m2",9350,"true"};
			{"rhsusf_m1240a1_m2_uik_usarmy_wd",9350,"true"};
			{"rhsusf_M1232_usarmy_wd",8600,"true"};

	    };
		spawnPoints[] =
		{
			{"$STR_HG_MARKER_2",{"vehicles_spawn_east"}}
		};
	};
};

class HG_VehicleShopWest  // HG_DefaultShop is just a placeholder for testing purposes, you can delete it completely and make your own
{
    conditionToAccess = "true"; // Example: "(playerSide in [west,independent]) AND ((rank player) isEqualTo 'COLONEL')"

    class Civilian
	{
	    displayName = "$STR_HG_SHOP_CIVILIAN";
		vehicles[] =
		{
		    {"C_SUV_01_F",8000,"true"};
			{"C_Van_02_transport_F",6000,"true"};
			{"C_Van_01_transport_F",6000,"true"};
			{"C_Offroad_01_F",7500,"true"};
			{"C_Offroad_02_unarmed_F",7300,"true"};
		};
	    spawnPoints[] =
		{
			{"$STR_HG_MARKER_1",{"vehicles_spawn_west"}}
		};
	};

	class Military
	{
	    displayName = "$STR_HG_SHOP_MILITARY";
		vehicles[] =
		{
		    {"rhs_tigr_msv",8500,"true"};
			{"rhs_kamaz5350_open_msv",6000,"true"};
			{"rhs_uaz_open_vdv",7500,"true"};
			{"rhs_uaz_vdv",7500,"true"};
			{"rhsusf_m1025_w",8600,"true"};
			{"rhsusf_m998_w_4dr",8600,"true"};
			{"rhsusf_m1151_m240_v2_usarmy_wd",9350,"true"};
			{"rhsusf_m1043_w_m2",9350,"true"};
			{"rhsusf_m1240a1_m2_uik_usarmy_wd",9350,"true"};
			{"rhsusf_M1232_usarmy_wd",8600,"true"};

	    };
		spawnPoints[] =
		{
			{"$STR_HG_MARKER_2",{"vehicles_spawn_west"}}
		};
	};
};
