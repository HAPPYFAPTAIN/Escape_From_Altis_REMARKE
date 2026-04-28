#include "\a3\editor_f\Data\Scripts\dikCodes.h";

["Escape From Arma","surrender_key", "Order To Surrender",
{
    private _randomPacifyChance = selectrandom[1,2,3,4,5];
    hint "Text";
    if (player getVariable "IntimidationPerk" > _randomPacifyChance and count (units group cursortarget) < player getVariable "IntimidationPerk" and typeOf cursorobject != "zombie_walker" and typeOf cursorobject != "zombie_runner" and typeOf cursorobject != "zombie_bolter" and cursorobject iskindOf "Man" and player distance cursorObject < 15 and not captive cursorObject) then
    {
        private _randomEnemyDialog = selectrandom["Please don't shoot me!","Don't shoot, please!","I surrender don't shoot me!","Okay okay i'll do whatever you want!", "Ahh shit!"];
        titletext[name cursorobject + ":\n" + _randomEnemyDialog, "PLAIN DOWN", -3];

        cursorobject action ["Surrender", cursorobject];
        cursorobject addaction ["Open Inventory",
        {
            params["_target","_caller"];
            if(!alive _target) then
            {
                removeallactions _target;
            }
            else
            {
                _caller action ["GEAR",_target];
            };
        },[], 0, true, false, "", "(_this distance cursorobject)<3"];

        cursorobject addaction ["Escort" ,
        {
            params["_target","_caller","_actionId"];
            if(!alive _target) then
            {
                removeallactions _target;
            }
            else
            {
                _target attachTo [_caller, [0.1, 2, -0.1]];
            };
            _caller addaction ["Stop escorting" ,
            {
                detach _target;
                player removeAction _actionId;
            }];
        },[], 0, true, false, "", "(_this distance cursorobject)<3"];
    };
}
, "", [DIK_TAB, [false, false, false]]] call CBA_fnc_addKeybind;
