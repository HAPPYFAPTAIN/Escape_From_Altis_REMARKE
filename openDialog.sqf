createdialog "dialogTest";
_ctrl = (finddisplay 1234) displayctrl 1500;

playerListArray = [];

{
playerListArray pushBack _x;
_name = str _x + "  |  " + name _x;
_ctrl lbAdd _name;
} foreach allunits;

_xp = player getvariable "XP";
_money = player getvariable "HG_Cash";
hintSilent format["XP  -  %1  |  Money  -  %2",str _xp ,str _money]; 