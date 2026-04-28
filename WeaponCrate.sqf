{
_x allowdamage true;
} foreach allplayers;

Zone = 1;
publicVariable "Zone";

_CrateSpawn50_50 = selectrandom [0, 1];

if(count allplayers > 1) exitWith {_CrateSpawn50_50 = 0};

if(_CrateSpawn50_50 == 0) then
{
	WeaponCrate hideobjectglobal true;
	WeaponCrate enablesimulation false;
};

if(_CrateSpawn50_50 == 1) then
{
	WeaponCrate enablesimulation true;
	WeaponCrate hideobjectglobal false;


	_Weapons1 = selectrandom['rhs_weap_hk416d10_LMT',
	'rhs_weap_aks74',
	'CUP_CZ_BREN2_556_14',
	'CUP_arifle_CZ805_GL_coyote',
	'CUP_arifle_AUG_A1',
	'CUP_arifle_AKMS_GL_top_rail',
	'rhs_weap_m14',
	'rhs_weap_m4a1_carryhandle',
	'rhs_weap_m4a1_blockII_bk',
	"rhs_weap_m16a4",
	"CUP_arifle_L85A2",
	"CUP_arifle_G36C",
	"CUP_Famas_F1",
	"CUP_arifle_AUG_A1",
	"CUP_arifle_AK103_railed",
	"CUP_arifle_Mk16_STD_SFG",
	"rhs_weap_m4_carryhandle",
	"CUP_arifle_CZ805_A1",
	"CUP_arifle_ACRC_blk_556",
	"CUP_arifle_AK74M_top_rail",
	"rhs_weap_M590_8RD",
	"rhs_weap_aks74n",
	"CUP_smg_MP7",
	"CUP_smg_MP5A5",
	"rhsusf_weap_MP7A2_desert",
	"CUP_smg_vityaz",
	"CUP_SKS",
	"rhs_weap_akms"];

	_Weapons2 = selectrandom['rhs_weap_hk416d10_LMT',
	'CUP_arifle_G3A3_modern_ris',
	'CUP_arifle_G36K_RIS',
	'CUP_arifle_G36A_AG36_RIS_wdl',
	'rhs_weap_aks74',
	'CUP_lmg_L7A2_Flat',
	'CUP_arifle_HK417_12_Wood',
	'CUP_arifle_FNFAL5061',
	'CUP_CZ_BREN2_556_14',
	'CUP_arifle_CZ805_GL_coyote',
	'CUP_hgun_BallisticShield_Armed',
	'CUP_arifle_AUG_A1',
	'CUP_arifle_AKMS_GL_top_rail',
	'CUP_arifle_AK107_GL_railed',
	'rhs_weap_akmn_gp25',
	'rhs_weap_ak74m_zenitco01',
	'rhs_weap_aks74',
	'rhs_weap_m14',
	'rhs_weap_m4a1_carryhandle',
	'rhs_weap_m4a1_blockII_bk',
	'rhs_weap_m16a4'];



	_Ammo1 = selectrandom
	[
	'rhsusf_mag_40Rnd_46x30_AP',
	'rhs_100Rnd_762x54mmR',
	'rhs_mag_30Rnd_556x45_M855_Stanag',
	'rhs_30Rnd_545x39_7N22_desert_AK',
	'rhs_mag_30Rnd_556x45_M855A1_PMAG_Tracer_Red',
	'rhs_30Rnd_545x39_7N10_2mag_AK',
	'rhs_30Rnd_545x39_7N6M_AK',
	'rhs_30Rnd_762x39mm'
	];

	_Ammo2 = selectrandom
	[
	'rhsusf_mag_40Rnd_46x30_AP',
	'rhs_mag_30Rnd_556x45_M855_Stanag',
	'rhs_30Rnd_545x39_7N22_desert_AK',
	'rhs_mag_30Rnd_556x45_M855A1_PMAG_Tracer_Red',
	'rhs_30Rnd_545x39_7N10_2mag_AK',
	'rhs_30Rnd_545x39_7N6M_AK',
	'rhs_30Rnd_762x39mm',
	'CUP_30Rnd_762x51_FNFAL_M'
	];


	WeaponCrate addweaponcargoglobal
	[_Weapons1, 1];

	WeaponCrate addmagazinecargoglobal
	[_Ammo1, 2];

	WeaponCrate addmagazinecargoglobal
	[_Ammo2, 2];

};
