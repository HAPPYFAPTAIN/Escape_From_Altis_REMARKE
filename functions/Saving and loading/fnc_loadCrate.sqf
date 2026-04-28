params["_player"];
[_player] execVM "functions\Saving and loading\fnc_wipeCrate.sqf";
sleep 0.1;
_weaponCrate = call compile format["%1_weapon_crate_1", _player];
_ammoCrate = call compile format["%1_ammo_crate_1", _player];
_gearCrate = call compile format["%1_gear_crate_1", _player];
_foodCrate = call compile format["%1_food_crate_1", _player];

_weaponParent = profileNamespace getVariable "weapon_crate" select 0;
_weapons = _weaponParent select 0;
_weaponAmountSelect = _weaponParent select 1;
{
    _weaponCrate addWeaponCargoGlobal [_x,_weaponAmountSelect select _forEachIndex];
} foreach _weapons;

_magazines = profileNamespace getVariable "weapon_crate" select 3;
{
    _weaponCrate addMagazineCargoGlobal [_x,1];
} foreach _magazines;

_items = profileNamespace getVariable "weapon_crate" select 1;
{
    _weaponCrate addItemCargoGlobal [_x,1];
} foreach _items;

_backpacks = profileNamespace getVariable "weapon_crate" select 2;
{
    _weaponCrate addBackpackCargoGlobal [_x,1];
} foreach _backpacks;

//Ammo Crate
sleep 0.1;
_weaponParent = profileNamespace getVariable "ammo_crate" select 0;
_weapons = _weaponParent select 0;
_weaponAmountSelect = _weaponParent select 1;
{
    _ammoCrate addWeaponCargoGlobal [_x,_weaponAmountSelect select _forEachIndex];
} foreach _weapons;

_magazines = profileNamespace getVariable "ammo_crate" select 3;
{
    _ammoCrate addMagazineCargoGlobal [_x,1];
} foreach _magazines;

_items = profileNamespace getVariable "ammo_crate" select 1;
{
    _ammoCrate addItemCargoGlobal [_x,1];
} foreach _items;

_backpacks = profileNamespace getVariable "ammo_crate" select 2;
{
    _ammoCrate addBackpackCargoGlobal [_x,1];
} foreach _backpacks;

//Gear Crate
sleep 0.1;
_weaponParent = profileNamespace getVariable "gear_crate" select 0;
_weapons = _weaponParent select 0;
_weaponAmountSelect = _weaponParent select 1;
{
    _gearCrate addWeaponCargoGlobal [_x,_weaponAmountSelect select _forEachIndex];
} foreach _weapons;

_magazines = profileNamespace getVariable "gear_crate" select 3;
{
    _gearCrate addMagazineCargoGlobal [_x,1];
} foreach _magazines;

_items = profileNamespace getVariable "gear_crate" select 1;
{
    _gearCrate addItemCargoGlobal [_x,1];
} foreach _items;

_backpacks = profileNamespace getVariable "gear_crate" select 2;
{
    _gearCrate addBackpackCargoGlobal [_x,1];
} foreach _backpacks;
//Food Crate
sleep 0.1;
_weaponParent = profileNamespace getVariable "food_crate" select 0;
_weapons = _weaponParent select 0;
_weaponAmountSelect = _weaponParent select 1;
{
    _foodCrate addWeaponCargoGlobal [_x,_weaponAmountSelect select _forEachIndex];
} foreach _weapons;

_magazines = profileNamespace getVariable "food_crate" select 3;
{
    _foodCrate addMagazineCargoGlobal [_x,1];
} foreach _magazines;

_items = profileNamespace getVariable "food_crate" select 1;
{
    _foodCrate addItemCargoGlobal [_x,1];
} foreach _items;

_backpacks = profileNamespace getVariable "food_crate" select 2;
{
    _foodCrate addBackpackCargoGlobal [_x,1];
} foreach _backpacks;

titleText ["Game loaded!", "BLACK IN", 3, true, true];
2 fadesound 1;
2 fademusic 1;