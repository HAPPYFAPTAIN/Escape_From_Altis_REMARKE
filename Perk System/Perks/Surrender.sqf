#include "\a3\editor_f\Data\Scripts\dikCodes.h";

EFA_fnc_surrenderUnit = {   
randomPacifyChance = selectrandom[1,2,3,4,5];  
if ( randomPacifyChance < player getVariable "IntimidationPerk" and count (units group cursortarget) < player getVariable "IntimidationPerk" and typeOf cursorobject != "zombie_walker" and typeOf cursorobject != "zombie_runner" and typeOf cursorobject != "zombie_bolter" and cursorobject iskindOf "Man" and player distance cursorObject < 15 and not captive cursorObject) then  
{  
randomEnemyDialog = selectrandom["Please don't shoot me!","Don't shoot, please!","I surrender don't shoot me!","Okay okay il do whatever you want.", "Ah shit."];  
titletext[name cursorobject + ":\n" + randomEnemyDialog, "PLAIN DOWN", -3];  
  
cursorobject action ["Surrender", cursorobject];  
  
cursorObject setCaptive true;  
CaptiveDetach = cursorobject;  
cursorobject addaction ["Open Inventory" ,  
{  
if(!alive cursorobject) then  
{  
removeallactions cursorobject;  
}  
else  
{  
player action ["GEAR",cursorobject];  
};  
},[], 0, true, false, "", "(_this distance cursorobject)<3"];  
CaptiveDetach = cursorobject;  
  
cursorobject addaction ["Escort" ,  
{  
if(!alive cursorobject) then  
{  
removeallactions cursorobject;  
}  
else  
{  
CaptiveDetach = cursorobject;  
cursorObject attachTo [player, [0.1, 2, -0.1]];  
};   
player addaction ["Stop escorting" ,   
{   
detach CaptiveDetach;  
removeallactions player;  
}];  
  
},[], 0, true, false, "", "(_this distance cursorobject)<3"];  
  
  
_oldCash = player getVariable "HG_Cash";  
player setVariable ["HG_Cash",_oldCash + cashToAdd];   
  
_oldXP = player getVariable "XP";  
player setVariable ["XP",_oldXP + 1];     
  
 if(player getVariable "XP" == 3) then        
 {   
 hintSilent format ["%1 Reached Level 1!", name player];   
  
_oldPerkpoints = player getVariable "PerkPoints";  
player setVariable ["PerkPoints",_oldPerkpoints + 1];   
  
 };        
 if(player getVariable "XP" == 6) then        
 {      
 hintSilent format ["%1 Reached Level 2!", name player];  
  
_oldPerkpoints = player getVariable "PerkPoints";  
player setVariable ["PerkPoints",_oldPerkpoints + 1];         
 };        
 if(player getVariable "XP" == 9) then        
 {     
 hintSilent format ["%1 Reached Level 3!", name player];  
   
_oldPerkpoints = player getVariable "PerkPoints";  
player setVariable ["PerkPoints",_oldPerkpoints + 1];        
 };        
     
 if(player getVariable "XP" == 13) then        
 {        
 hintSilent format ["%1 Reached Level 4!", name player];  
  
_oldPerkpoints = player getVariable "PerkPoints";  
player setVariable ["PerkPoints",_oldPerkpoints + 1];     
 };     
        
 if(player getVariable "XP" == 20) then        
 {   
 hintSilent format ["%1 Reached Level 5!", name player];  
  
_oldPerkpoints = player getVariable "PerkPoints";  
player setVariable ["PerkPoints",_oldPerkpoints + 2];        
 };       
       
 if(player getVariable "XP" == 25) then        
 {       
 hintSilent format ["%1 Reached Level 6!", name player];  
   
_oldPerkpoints = player getVariable "PerkPoints";  
player setVariable ["PerkPoints",_oldPerkpoints + 1];        
 };       
  
 if(player getVariable "XP" == 30) then        
 {        
 hintSilent format ["%1 Reached Level 7!", name player];  
   
_oldPerkpoints = player getVariable "PerkPoints";  
player setVariable ["PerkPoints",_oldPerkpoints + 1];  
 };    
     
 if(player getVariable "XP" == 36) then        
 {    
 hintSilent format ["%1 Reached Level 8!", name player];  
   
_oldPerkpoints = player getVariable "PerkPoints";  
player setVariable ["PerkPoints",_oldPerkpoints + 1];     
 };    
      
 if(player getVariable "XP" == 43) then        
 {     
 hintSilent format ["%1 Reached Level 9!", name player];  
  
_oldPerkpoints = player getVariable "PerkPoints";  
player setVariable ["PerkPoints",_oldPerkpoints + 1];      
 };   
  
 if(player getVariable "XP" == 50) then        
 {     
 hintSilent format ["%1 Reached Level 10!", name player];   
  
_oldPerkpoints = player getVariable "PerkPoints";  
player setVariable ["PerkPoints",_oldPerkpoints + 2];     
 };   
       
 if(player getVariable "XP" == 56) then        
 {     
 hintSilent format ["%1 Reached Level 11!", name player];  
  
_oldPerkpoints = player getVariable "PerkPoints";  
player setVariable ["PerkPoints",_oldPerkpoints + 1];      
 };      
    
 if(player getVariable "XP" == 62) then        
 {      
 hintSilent format ["%1 Reached Level 12!", name player];  
_oldPerkpoints = player getVariable "PerkPoints";  
player setVariable ["PerkPoints",_oldPerkpoints + 1];      
 };    
      
 if(player getVariable "XP" == 68) then        
 {     
 hintSilent format ["%1 Reached Level 13!", name player];  
_oldPerkpoints = player getVariable "PerkPoints";  
player setVariable ["PerkPoints",_oldPerkpoints + 1];       
 };        
     
 if(player getVariable "XP" == 74) then        
 {        
 hintSilent format ["%1 Reached Level 14!", name player];  
  
_oldPerkpoints = player getVariable "PerkPoints";  
player setVariable ["PerkPoints",_oldPerkpoints + 1];   
 };     
        
 if(player getVariable "XP" == 84) then        
 {        
 hintSilent format ["%1 Reached Level 15!", name player];  
  
_oldPerkpoints = player getVariable "PerkPoints";  
player setVariable ["PerkPoints",_oldPerkpoints + 2];  
 };       
       
 if(player getVariable "XP" == 91) then        
 {        
 hintSilent format ["%1 Reached Level 16!", name player];    
  
_oldPerkpoints = player getVariable "PerkPoints";  
player setVariable ["PerkPoints",_oldPerkpoints + 1];  
 };            
 if(player getVariable "XP" == 98) then        
 {        
 hintSilent format ["%1 Reached Level 17!", name player];  
  
_oldPerkpoints = player getVariable "PerkPoints";  
player setVariable ["PerkPoints",_oldPerkpoints + 1];      
 };   
       
 if(player getVariable "XP" == 105) then        
 {     
 hintSilent format ["%1 Reached Level 18!", name player];    
  
_oldPerkpoints = player getVariable "PerkPoints";  
player setVariable ["PerkPoints",_oldPerkpoints + 1];      
 };    
  
 if(player getVariable "XP" == 115) then        
 {        
 hintSilent format ["%1 Reached Level 19!", name player];    
  
_oldPerkpoints = player getVariable "PerkPoints";  
player setVariable ["PerkPoints",_oldPerkpoints + 1];     
 };  
        
 if(player getVariable "XP" == 125) then        
 {     
 hintSilent format ["%1 Reached Level 20!", name player];  
  
_oldPerkpoints = player getVariable "PerkPoints";  
player setVariable ["PerkPoints",_oldPerkpoints + 2];   
 };    
  
 if(player getVariable "XP" == 135) then        
 {     
 hintSilent format ["%1 Reached Level 21!", name player];  
  
_oldPerkpoints = player getVariable "PerkPoints";  
player setVariable ["PerkPoints",_oldPerkpoints + 1];  
 };    
  
 if(player getVariable "XP" == 145) then        
 {     
 hintSilent format ["%1 Reached Level 22!", name player];  
  
_oldPerkpoints = player getVariable "PerkPoints";  
player setVariable ["PerkPoints",_oldPerkpoints + 1];  
 };   
  
 if(player getVariable "XP" == 155) then        
 {     
 hintSilent format ["%1 Reached Level 23!", name player];  
  
_oldPerkpoints = player getVariable "PerkPoints";  
player setVariable ["PerkPoints",_oldPerkpoints + 1];  
  
 };   
  
 if(player getVariable "XP" == 165) then        
 {     
 hintSilent format ["%1 Reached Level 24!", name player];  
  
_oldPerkpoints = player getVariable "PerkPoints";  
player setVariable ["PerkPoints",_oldPerkpoints + 1];  
  
 };   
  
 if(player getVariable "XP" == 175) then        
 {     
 hintSilent format ["%1 Reached Level 25!", name player];  
  
_oldPerkpoints = player getVariable "PerkPoints";  
player setVariable ["PerkPoints",_oldPerkpoints + 2];   
  
 };   
  
 if(player getVariable "XP" == 185) then        
 {     
 hintSilent format ["%1 Reached Level 26!", name player];  
  
_oldPerkpoints = player getVariable "PerkPoints";  
player setVariable ["PerkPoints",_oldPerkpoints + 1];  
 };   
  
 if(player getVariable "XP" == 195) then        
 {     
 hintSilent format ["%1 Reached Level 27!", name player];  
  
_oldPerkpoints = player getVariable "PerkPoints";  
player setVariable ["PerkPoints",_oldPerkpoints + 1];  
 };   
  
 if(player getVariable "XP" == 205) then        
 {     
 hintSilent format ["%1 Reached Level 28!", name player];  
  
_oldPerkpoints = player getVariable "PerkPoints";  
player setVariable ["PerkPoints",_oldPerkpoints + 1];  
  
 };   
  
 if(player getVariable "XP" == 215) then        
 {     
 hintSilent format ["%1 Reached Level 29!", name player];  
  
_oldPerkpoints = player getVariable "PerkPoints";  
player setVariable ["PerkPoints",_oldPerkpoints + 1];  
  
 };   
  
 if(player getVariable "XP" == 230) then        
 {     
 hintSilent format ["%1 Reached Level 30!", name player];  
   
_oldPerkpoints = player getVariable "PerkPoints";  
player setVariable ["PerkPoints",_oldPerkpoints + 10];   
 };     
};
 
};

["Ravage - Chernarus","surrender_key", "Order To Surrender",
{
[] call EFA_fnc_surrenderUnit;
}
, "", [DIK_TAB, [true, true, false]]] call CBA_fnc_addKeybind;
