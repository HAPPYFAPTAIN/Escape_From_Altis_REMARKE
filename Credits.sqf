
waitUntil {!(isNull (findDisplay 46))};

_subject = player createDiarySubject ["Escape From Arma", "Escape From Arma"];

_log_briefing = player createDiaryRecord ["Escape From Arma", ["Factions", "

<br /><font size='18' color='#00cc00'>Freedom and Independence Army (INDFOR)
<br />
<br /><font size='18' color='#0033cc'>Scavs Of Altis (BLUFOR)
<br />
<br /><font size='18' color='#cc0000'>Altian Communist Party (OPFOR)
<br />
<br /><font size='18' color='#eaff00'>Renegades (CIVILIAN)
"
]];

_log_briefing = player createDiaryRecord ["Escape From Arma", ["Perks", "

<br /><font size='18'>Bargener:
<br /><font size='15'>Traders sell you gear at a much cheaper price and increases the amount money gained by completing tasks.
<br />
<br /><font size='18'>Charisma:
<br /><font size='15'>Allows you to join factions and increases the amount money gained by killing.
<br />
<br /><font size='18'>Survivor:
<br /><font size='15'>Respawn with better gear apon death.
<br />
<br /><font size='18'>Marksman:
<br /><font size='15'>Reduces weapon sway.
<br />
<br /><font size='18'>Stealth:
<br /><font size='15'>Makes the player harder to detect by enemies.
<br />
<br /><font size='18'>Speed:
<br /><font size='15'>Increases player animation speed.
"
]];

_log_briefing = player createDiaryRecord ["Escape From Arma", ["Controls", "

<br />Perk Menu [ NUMPAD 5 ]
<br />
<br />Play Dead [ SHIFT + NUMPAD PLUS (+) ]
<br />
<br />Call Group [ CTRL + SHIFT + NUMPAD 0 ]
<br />
<br />Suicide [ CTRL + SHIFT + K ]
<br />
<br />Holster Weapon [ 0 ]
<br />
<br />Open Teammates inventory [ SHIFT + L ]
"
]];
/*
_log_briefing = player createDiaryRecord ["Escape From Arma", ["Story", "

<t size='22' font='EtelkaNarrowMediumPro'>After the annexation of Altis by the Russian Federation a violent and brutal civil war broke out between the Altian Communist Party and the Freedom and Independence Army leaving the island in ruins, some warzones have become hot spots for scavengers like yourself to join the fighting, your time is now.                    Fight, Survive, Escape.</t> <br /> <t size='4' font='EtelkaNarrowMediumPro'> Welcome to the <t size='4' font='EtelkaNarrowMediumPro' color='#cc0000'>Zone</t>
"
]];
*/
_log_briefing = player createDiaryRecord ["Escape From Arma", ["What is Escape From Arma?", "

Escape From Arma - Altis is a hardcore looter shooter survival scenario inspired by the game 'Escape From Tarkov'.
The main goal of the mission is to escape, you do that by earning $75,000 from killing, selling and completing missions for faction commanders and then launching your escape.
To begin your escape you must go to the 'Escape' marker located in the black zone and pay a scavenger $75,000 to start your escape.
If you die you lose everything you have including the weapons you went in with,
but if you make it out alive you can store everything you earned in your base for later use or trade it in for money.
"
]];
