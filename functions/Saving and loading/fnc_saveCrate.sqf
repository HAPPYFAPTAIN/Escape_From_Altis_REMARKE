params["_player"];
_weaponCrate = call compile format["%1_weapon_crate_1", _player];
_ammoCrate = call compile format["%1_ammo_crate_1", _player];
_gearCrate = call compile format["%1_gear_crate_1", _player];
_foodCrate = call compile format["%1_food_crate_1", _player];

_dataArray = [];
_weapons = getWeaponCargo _weaponCrate;
_items = ItemCargo _weaponCrate;
_magazines = magazineCargo _weaponCrate;
_backpacks = backpackCargo _weaponCrate;

_dataArray pushBack _weapons;
_dataArray pushBack _items;
_dataArray pushBack _backpacks;
_dataArray pushBack _magazines;

sleep 0.1;
profileNamespace setVariable ["weapon_crate",_dataArray];

sleep 1;

_dataArray = [];
_weapons = getWeaponCargo _ammoCrate;
_items = ItemCargo _ammoCrate;
_magazines = magazineCargo _ammoCrate;
_backpacks = backpackCargo _ammoCrate;

_dataArray pushBack _weapons;
_dataArray pushBack _items;
_dataArray pushBack _backpacks;
_dataArray pushBack _magazines;
sleep 0.4;
profileNamespace setVariable ["ammo_crate",_dataArray];

sleep 1;

_dataArray = [];
_weapons = getWeaponCargo _gearCrate;
_items = ItemCargo _gearCrate;
_magazines = magazineCargo _gearCrate;
_backpacks = backpackCargo _gearCrate;

_dataArray pushBack _weapons;
_dataArray pushBack _items;
_dataArray pushBack _backpacks;
_dataArray pushBack _magazines;
sleep 0.5;
profileNamespace setVariable ["gear_crate",_dataArray];

sleep 1;

_dataArray = [];
_weapons = getWeaponCargo _foodCrate;
_items = ItemCargo _foodCrate;
_magazines = magazineCargo _foodCrate;
_backpacks = backpackCargo _foodCrate;
_dataArray pushBack _weapons;
_dataArray pushBack _items;
_dataArray pushBack _backpacks;
_dataArray pushBack _magazines;
sleep 0.6;
profileNamespace setVariable ["food_crate",_dataArray];
