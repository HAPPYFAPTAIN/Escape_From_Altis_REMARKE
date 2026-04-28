params["_player"];

_weaponCrate = format["%1_weapon_crate_1", _player];
_ammoCrate = format["%1_ammo_crate_1", _player];
_gearCrate = format["%1_gear_crate_1", _player];
_foodCrate = format["%1_food_crate_1", _player];

clearWeaponCargoGlobal call compile _weaponCrate;
clearWeaponCargoGlobal call compile _ammoCrate;
clearWeaponCargoGlobal call compile _gearCrate;
clearWeaponCargoGlobal call compile _foodCrate;

clearBackpackCargoGlobal call compile _weaponCrate;
clearBackpackCargoGlobal call compile _ammoCrate;
clearBackpackCargoGlobal call compile _gearCrate;
clearBackpackCargoGlobal call compile _foodCrate;

clearItemCargoGlobal call compile _weaponCrate;
clearItemCargoGlobal call compile _ammoCrate;
clearItemCargoGlobal call compile _gearCrate;
clearItemCargoGlobal call compile _foodCrate;

clearMagazineCargoGlobal call compile _weaponCrate;
clearMagazineCargoGlobal call compile _ammoCrate;
clearMagazineCargoGlobal call compile _gearCrate;
clearMagazineCargoGlobal call compile _foodCrate;
