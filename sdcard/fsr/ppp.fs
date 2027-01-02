\  @brief
\      Pocket Power Pack
\      
\      Model railroad power pack (throttle).
\      HW based on STM32WB55 Nucleo and Firefly.
\  @file
\      ppp.fs
\  @author
\      Peter Schmid, peter@spyr.ch
\  @date
\      2025-01-21
\  @remark
\      Language: Mecrisp-Stellaris Forth
\  @copyright
\      Peter Schmid, Switzerland
\      For details see copyright.txt

CR .( ppp.fs loading ... )

5 constant PWM_MODE
3 constant OUTPUT_MODE
3 constant BRIDGE_PORT_A  \ Nucleo D3, Firefly D0
6 constant BRIDGE_PORT_B  \ Nucleo D6, Firefly D1

0 variable menu        \ DC:  0 mode, 1 pwm1, 2 pwm2; 
                       \ DCC: 0 mode, 1 slots, 2 functions, 
                       \      3 user functions 1st, 4 user functions 2nd
2 constant maxmenu-dc
6 constant maxmenu-dcc
maxmenu-dcc variable maxmenu
0 variable power       \ power off
1 variable dcc         \ 0 DC, 1 DCC
1 variable command     \ 0 no, 1 CDC, 2 SER, 3 BLE  DCC-EX interface
1 variable direction   \ 1 forward, 0 reverse
1 variable brake       \ 1 brake
0 variable speed       \ 0 off, 1000 max
0 variable dcc-speed   \ 0 off, 1 emergency off, 2 min, 126 max
5 variable pwmselect   \ 0 0.5 kHz, 1 1 kHz, 2 2 kHz, 
                       \ 3 4 kHz,   4 8 kHz, 5 16 kHz, 6 32 kHz
0 variable display-off

10  variable throttle-refresh-time 
100 variable display-refresh-time

\ Irail array
100 constant #Irail
#Irail cells buffer: Irails
0 variable Irail#
0.9021878e variable *Irail

\ slots array
4 constant #SLOT
0 variable slot#  \ active slot 0..3
#SLOT cells buffer: slots
#SLOT cells buffer: slot-names
#SLOT cells buffer: slot-functions

\ user-functions array
8 constant #USER_FUNCTION
0 variable user-function#  \ active function 0..7 (F0 .. F28, bitwise coding
#USER_FUNCTION cells buffer: user-functions

\ switches arrays
8 constant #SWITCH
#SWITCH cells buffer: switches      \ switch numbers in linear address format
#SWITCH cells buffer: switch-states \ false closed, true 
#SWITCH cells buffer: switch-names  \ counted strings pointers, describe the switch

: speed@ ( -- u ) \  get speed u (0 .. 1000) from potentiometer
  0 apin@ 4 / dup
  1000 > if  drop 1000 then dup speed !
;

: dcc-speed@ ( -- u ) \  get dcc-speed u (0, 2 .. 126) from potentiometer
  0 apin@ 32 / dup
  1 = if 
    drop 0 
  else 
    dup 127 >= if 
      drop 126
    then
  then 
  dup dcc-speed !
;

: %pwm ( -- u ) \ get PWM u 0 .. 100 %
  speed @ 10 /
; 

: Vusb (  -- r ) \ USB voltage 
  vref@ s>f 1k f/              \ Vref
  4 apin@ s>f 1e 4096e f/ f* f* \ V measure
  2.0e f*                        \ 1/2 voltage divider
;

: Vrail (  -- r ) \ rail voltage 
  vref@ s>f 1k f/                \ Vref
  2 apin@ s>f 1.0e 4096e f/ f* f* \ V measure
  10k f/ 68k 10k f+ f*             \ 68 k 10 k voltage divider
;

: Vlipo (  -- r ) \ LiPo voltage 0
  vref@ s>f 1k f/              \ Vref
  1 apin@ s>f 1e 4096e f/ f* f* \ V measure
  2.0e f*                          \ 1/2 voltage divider
;

: Irail ( -- r ) \ rail current [A]
  0.0e
  #Irail 0 do
    \ sum all elements
    i cells Irails + @
    f+
  loop
  #Irail s>f f/ \ average
;

: +Irail ( --  ) \ increment Irail#
  Irail# dup @ 1+ 
  dup #Irail >= if 
    drop 0 
  then 
  swap ! 
;

: 0Irail ( --  ) \ set all Irails elements to 0.0e
  0.0e
  #Irail 0 do
    dup i cells Irails + !
  loop
  drop
 ;

: Irail! ( --  ) \ update current Irail element
  vref@ s>f 1k f/                \ Vref
  3 apin@ s>f 1.0e 4096e f/ f* f* \ V measure -> A
  *Irail @ f*                       \ correction factor
  Irail# @ cells Irails + !         \ save Irail value
  +Irail
;

\ Manage display
\ **************

: .Vrail ( -- ) \ print rail voltage
  2 oledfont
  0 0 oledpos! 1 set-precision
  ." Vr " Vrail f. 
;

: .Vlipo ( -- ) \ print LiPo voltage
  2 oledfont
  64 0 oledpos! 2 set-precision
  ." Vb " Vlipo f. 
;


: .Irail ( -- ) \ print rail current [A]
  3 oledfont
  0 4 oledpos! 3 set-precision
  ." I " Irail f. ." A"
;

: u.pwm ( u -- ) \ print PWMcommand
  dup 10 < if
    u.   ." %    "
  else
    dup 100 < if
      u.  ." %   "
    else
      u.   ." %  "
    then
  then
;

: u.speed ( u -- ) \ print speed step
  dup 10 < if
    u.   ." st   "
  else
    dup 100 < if
      u.  ." st  "
    else
      u.   ." st " 
    then
  then
;

: .speed ( -- ) \ print speed (PWM or DCC step)
  3 oledfont
  0 2 oledpos!
  dcc @ if
    direction @ if 
      ."   " dcc-speed @ u.speed ." >"
    else 
      ." < " dcc-speed @ u.speed ."  " 
    then
  else
    direction @ if 
     ."   " %pwm u.pwm           ." >" 
    else 
     ." < " %pwm u.pwm           ."  "
    then
 then
;

: .mode ( -- ) \ print mode menu
  0 oledfont
  0 6 oledpos!
   \ 012345678901234567890
  ." Rail Mode CMD  Displ" 
  power @ if 
  ." [ON] "
   else
  ."  ON  "
  then
  dcc @ if 
       ." [DCC] " 
  else ." [DC]C " then 
  command @ case 
    0 of     ." no   " endof
    1 of     ." CDC  " endof
    2 of     ." SER  " endof
    3 of     ." BLE  " endof
  endcase
                  ." DARK "
;

: .BRK ( -- )
  brake @ if ." [BRK]" else ."  BRK " then
;

: .pwm-menu ( -- ) \ print first PWM menu
  0 oledfont
  0 6 oledpos!
          \ 012345678901234567890
         ." PWM Frequency [kHz] 1"
  pwmselect @ case
          \ 012345678901234567890
          \ [BRK]
    0 of .BRK ." [.5]   1    2   " endof
    1 of .BRK ."  .5   [1]   2   " endof
    2 of .BRK ."  .5    1   [2]  " endof
         .BRK ."  .5    1    2   "
  endcase
;

: .pwm-menu1 ( -- ) \ print second PWM menu
  0 oledfont
  0 6 oledpos!
          \ 012345678901234567890
         ." PWM Frequency [kHz] 2"
  pwmselect @ case
          \ 012345678901234567890
    3 of ."  [4]   8    16   32 " endof
    4 of ."   4   [8]   16   32 " endof
    5 of ."   4    8   [16]  32 " endof
    6 of ."   4    8    16  [32]" endof
         ."   4    8    16   32 "
  endcase
;

: .dc-menu ( -- ) \ print DC menus
  menu @ case
    0 of .mode endof
    1 of .pwm-menu endof
    2 of .pwm-menu1 endof
  endcase
;

: u-. ( u -- ) \ like u. but without trailing space
  0 <# #s #> TYPE 
;

: [u-]. ( u -- ) \ like u-. but with brackets
  0 [char] [ emit <# #s #> TYPE [char] ] emit
;

: .dcc-slot-item ( u f -- ) \ print u item, f selected
  if
    dup 10 < if
      space [u-]. space
    else dup 100 <  if [u-]. space 
      else
        [u-].
      then
    then
  else
    dup 10 <  if
      space space  u-.  space space
    else dup 100 <  if
        space u-. space space
      else
        space u-. space
      then
    then
  then
; 

: .dcc-menu-slot ( -- ) \ print slots
  0 oledfont
  0 6 oledpos!
   \ 012345678901234567890
  ." Slots                " 
  slot# @ 
  #SLOT 0 do
    dup i =  i DCCaddress@ swap .dcc-slot-item
  loop
  drop
;

: .dcc-menu-functions ( -- ) \ print functions
  0 oledfont
  0 6 oledpos!
   \ 012345678901234567890
  ." Functions            "
  slot# @ DCCfunction@ user-function# ! user-function#
  dup 1 swap bit@ if ." [Lgt]" else ." Lght " then \ F0
  dup 2 swap bit@ if ." [Bll]" else ." Bell " then \ F1
  dup 4 swap bit@ if ." [Hrn]" else ." Horn " then \ F2
    256 swap bit@ if ." [Mte]" else ." Mute " then \ F8
;

: .function-bit ( u -- ) \ print function bit u from active slot, if set with [u]
  cells user-functions + @  dup \ get the function number
  1 swap lshift
  slot# @ DCCfunction@ user-function# ! user-function# bit@ \ get the function bits
  swap dup 10 < if space then \ add a space 
  swap if [u-]. else space u-. space then space \ F0
;

: .dcc-menu-user-1 ( -- ) \ print user functions line 1
  0 oledfont
  0 6 oledpos!
   \ 012345678901234567890
  ." User Functions 1st   "
  4 0 do i .function-bit loop
;

: .dcc-menu-user-2 ( -- ) \ print user functions line 2
  0 oledfont
  0 6 oledpos!
   \ 012345678901234567890
  ." User Functions 2nd   "
  8 4 do i .function-bit loop
;

: .switch ( u -- ) \ print switch address u, if set with [u]
  dup cells switch-states + @ \ get state 
  swap cells switches + @     \ get switch address
  dup 10 < if space then  \ add a space 
  swap if [u-]. else space u-. space then space 
;

: .dcc-menu-switch-1 ( -- ) \ print switch addresses and their state
  0 oledfont
  0 6 oledpos!
   \ 012345678901234567890
  ." Switches [thrown] 1st" 
  4 0 do i .switch loop
;

: .dcc-menu-switch-2 ( -- ) \ print switch addresses and their state
  0 oledfont
  0 6 oledpos!
   \ 012345678901234567890
  ." Switches [thrown] 2nd" 
  8 4 do i .switch loop
;

: .dcc-menu ( -- ) \ print DCC menus
  menu @ case
    0 of .mode endof
    1 of .dcc-menu-slot endof
    2 of .dcc-menu-functions endof
    3 of .dcc-menu-user-1 endof
    4 of .dcc-menu-user-2 endof
    5 of .dcc-menu-switch-1 endof
    6 of .dcc-menu-switch-2 endof
  endcase
;

: .menu ( -- ) \ main menu
  dcc @ if
    .dcc-menu
  else
    .dc-menu
  then
;

: ppp-display ( -- )  \ display throttle infos every 100 ms till button is pressed
  oledframe
  >oled
  begin
     .Vrail .Vlipo 
     .speed
     .Irail 
     .menu
     oledupdate
     display-refresh-time @ osDelay drop
  button? until
  >term
;


\ Evaluate buttons
\ ****************

: mode-power ( -- ) \ set power mode
  power @ if
    \ switch on
    dcc @ if
      \ DCC
      DCCstart
      -1 slot# @ DCCstate!
    else
      DCCstop
      \ DC -> PWM
      0 BRIDGE_PORT_A pwmpin!
      0 BRIDGE_PORT_B pwmpin!
      2 pwmprescale     \ 16 kHz
      PWM_MODE BRIDGE_PORT_A dmod   \ set port (e.g. D0) to pwm
      PWM_MODE BRIDGE_PORT_B dmod   \ set port (e.e. D1) to pwm
    then
  else
    \ switch off rails
    DCCstop
    0 BRIDGE_PORT_A pwmpin!
    0 BRIDGE_PORT_B pwmpin!
    OUTPUT_MODE BRIDGE_PORT_A dmod   \ set port (e.g. D0) to output
    OUTPUT_MODE BRIDGE_PORT_B dmod   \ set port (e.g. D1) to output
  then
;

: mode-button ( u -- ) \ mode buttons, u key (d .. g)
  case
    [char] d of         \ switch on/off
      power @ 0= power ! \ toggle power
      mode-power
    endof
    [char] e of     \ DC or DCC
      dcc @ 0= dcc ! \ toggle DCC
      dcc @ if maxmenu-dcc else maxmenu-dc then maxmenu !
      mode-power
    endof          
    [char] f of   \ command interface for DCC-EX 
     command @ case
        0 of 1 cdc endof
        1 of 2 uart endof
        2 of 3 crs endof
        3 of 0 cdc null endof
          0 cdc null
      endcase
      command !
    endof
    [char] g of  \ switch off display (dark)
      1 display-off ! oledclr oledupdate
    endof 
  endcase
;

: pwm-button ( u -- ) \ Brake and PWM1 buttons, u key (d .. g)
  case
    [char] d of brake @ 0= brake ! endof           \ toggle brake
    [char] e of 0 pwmselect ! 64 pwmprescale endof \ 500 Hz
    [char] f of 1 pwmselect ! 32 pwmprescale endof \ 1 kHz
    [char] g of 2 pwmselect ! 16 pwmprescale endof \ 2 kHz
  endcase
;

: pwm-button1 ( u -- ) \ PWM2 buttons, u key (d .. g)
  case
    [char] d of 3 pwmselect !  8 pwmprescale endof \ 4 kHz
    [char] e of 4 pwmselect !  4 pwmprescale endof \ 8 kHz
    [char] f of 5 pwmselect !  2 pwmprescale endof \ 16 kHz
    [char] g of 6 pwmselect !  1 pwmprescale endof \ 32  kHz
  endcase
;

: slot-button ( u -- ) \ select DCC slot, u key (d .. g)
  0 slot# @ DCCstate!  \ disable old slot
  case
    [char] d of 0 endof
    [char] e of 1 endof
    [char] f of 2 endof
    [char] g of 3 endof
    ( default)  0
  endcase
  dup slot# ! -1 swap DCCstate!
;

: functions-button ( u -- ) \ functions buttons, u key (d .. g)
  case
    [char] d of 1   endof \ F0 Light
    [char] e of 2   endof \ F1 Bell
    [char] f of 4   endof \ F2 Horn
    [char] g of 256 endof \ F8 Mute
    ( default)  0
  endcase
  dup if 
    \ there is something to change
    slot# @ DCCfunction@ user-function# !
    dup user-function# bit@ if
      \ bit already set
      slot# @ -DCCfunction!
    else
      \ bit already reset
      slot# @ DCCfunction!
    then
  else
    drop
  then
;

: user-button ( u -- ) \ u 0..7 user functions
  cells user-functions + @  \ get the function number
  1 swap lshift dup
  slot# @ DCCfunction@ user-function# !   \ get the function bits
  user-function# bit@ if
    slot# @ -DCCfunction!
  else
    slot# @ DCCfunction!
  then
;

: user-button-1 ( u -- ) \ functions buttons, u key (d .. g)
  [char] d - user-button \ 'd'=0, .., 'g'=3
;

: user-button-2 ( u -- ) \ functions buttons, u key (d .. g)
  [char] d - 4 + user-button \ 'd'=4, .., 'g'=7
;

: switch-button ( u -- ) \ u 0..7 switches
  dup cells switch-states +  \ get state address ( -- id a- )
  dup @ 0= dup  ( -- id a- state state )
  rot !
  swap cells switches + @     \ get switch address
  true -rot DCCaccessory!
;

: switch-button-1 ( u --- )
  [char] d - switch-button \ 'd'=0, .., 'g'=3
;

: switch-button-2 ( u --- )
  [char] d - 4 + switch-button \ 'd'=4, .., 'g'=7
;

: menu-button ( u -- ) \ menu buttons
  display-off @ if
    drop 0 display-off !
  else
    menu @ case
      0 of mode-button endof 
      1 of dcc @ if slot-button else pwm-button then endof
      2 of dcc @ if functions-button else pwm-button1 then endof
      3 of user-button-1 endof
      4 of user-button-2 endof
      5 of switch-button-1 endof
      6 of switch-button-2 endof
   endcase
  then
;

: ppp-menu ( -- ) \ display throttle infos till a button is pressed (task)
  #SLOT 0 do
    \ init default slot addresses
    slots i cells + @ i DCCaddress!
  loop
  begin
    display-off @ 0= if 
      ppp-display \ display is on (not dark)
    then
    button case
      [char] a of 0 direction ! endof      \ reverse
      [char] b of menu @ 1+ dup maxmenu @ > if drop 0 then menu ! endof \ menu down
      [char] h of menu @ 1- dup 0 < if drop maxmenu @ then menu ! endof \ menu up
      [char] c of 1 direction ! endof      \ forward
      menu-button \ any other button (d, e, f, g)
    endcase
  again
;

task ppp-menu&


\ Throttle
\ ********

: dc-throttle ( -- ) \ control the PWM pins
  speed@
  dup 10 < if drop 0 then     \ below 10 (1%) is considered as 0
  dup 990 > if drop 1000 then \ over 990 (99%) is considered as 1000
  direction @ if
    \ forward
    brake @ if
      1000        BRIDGE_PORT_A pwmpin!
      1000 swap - BRIDGE_PORT_B pwmpin!
    else
      0           BRIDGE_PORT_B pwmpin!
                  BRIDGE_PORT_A pwmpin!
    then
  else
    \ reverse
    brake @ if
      1000        BRIDGE_PORT_B pwmpin!
      1000 swap - BRIDGE_PORT_A pwmpin!
    else
      0           BRIDGE_PORT_A pwmpin!
                  BRIDGE_PORT_B pwmpin!
    then
 then
;

: dcc-throttle ( -- ) \ set speed and direction of the selected slot
  dcc-speed@ slot# @ DCCspeed!
  direction @  slot# @ DCCdirection!
;

: throttle ( -- ) \ control the speed, update every 10 ms (task)
  0Irail
  begin
    throttle-refresh-time @ osdelay drop
    dcc @ if dcc-throttle else dc-throttle then
    Irail!
  again
;

task throttle&

\ this should part of /etc/rc.local to start the threads
\
\ 2000 osDelay drop \ time to display flash screen
\ oledclr  
\ throttle& construct
\ ' throttle throttle& start-task
\ ppp-menu& construct
\ ' ppp-menu ppp-menu& start-task



