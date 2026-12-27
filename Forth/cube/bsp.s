/**
 *  @brief
 *      Board Support Package.
 *
 *		LEDs and switches.
 *  @file
 *      bsp.s
 *  @author
 *      Peter Schmid, peter@spyr.ch
 *  @date
 *      2020-03-26
 *  @remark
 *      Language: ARM Assembler, STM32CubeIDE GCC
 *  @copyright
 *      Peter Schmid, Switzerland
 *
 *      This project Mecrsip-Cube is free software: you can redistribute it
 *      and/or modify it under the terms of the GNU General Public License
 *      as published by the Free Software Foundation, either version 3 of
 *      the License, or (at your option) any later version.
 *
 *      Mecrsip-Cube is distributed in the hope that it will be useful, but
 *      WITHOUT ANY WARRANTY; without even the implied warranty of
 *      MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the GNU
 *      General Public License for more details.
 *
 *      You should have received a copy of the GNU General Public License
 *      along with Mecrsip-Cube. If not, see http://www.gnu.org/licenses/.
 */


@ -----------------------------------------------------------------------------
		Wortbirne Flag_visible, ".greet"
print_greet:
.type print_greet, %function
		@ ( --  ) print greeting
@ -----------------------------------------------------------------------------
	push	{lr}
#if MECRISP_4TH_CALCULATOR == 1
	pushdatos
	ldr		tos, =ForthCalculatorMsg	// print 4TH Calculator
	bl		fs_strlen
	bl		stype
#endif
#if MECRISP_POCKET_POWER_PACK == 1
	pushdatos
	ldr		tos, =PocketPowerPackMsg	// print pocket power pack
	bl		fs_strlen
	bl		stype
#endif
	pushdatos
	ldr		tos, =MecrispCubeVersion	// print Mecrisp-Cube version
	bl		fs_strlen
	bl		stype
	pushdatos
	ldr		tos, =MecrispVersion
	bl		fs_strlen
	bl		stype
	welcome " by Matthias Koch. "
	pushdatos
	ldr		tos, =BSP_Version	// print Cube and BLE version
	bl		fs_strlen
	bl		stype
	pushdatos
	ldr		tos, =RTOS_Version	// print RTOS version
	bl		fs_strlen
	bl		stype
	pushdatos
	ldr		tos, =FS_Version	// print file system version
	bl		fs_strlen
	bl		stype
	pushdatos
	ldr		tos, =VI_Version	// print vi system version
	bl		fs_strlen
	bl		stype
	pushdatos
	ldr		tos, =TINY_Version	// print TinyUSB system version
	bl		fs_strlen
	bl		stype
	pushdatos
	ldr		tos, =BSP_Modules	// print activated modules
	bl		fs_strlen
	bl		stype
	pop		{pc}


@ -----------------------------------------------------------------------------
		Wortbirne Flag_visible, "led1!"
set_led1:
.type set_led1, %function
		@ ( n --  ) set LED1 (blue)
@ -----------------------------------------------------------------------------
	push	{lr}
	movs	r0, tos
	drop
	bl		BSP_setLED1
	pop		{pc}

@ -----------------------------------------------------------------------------
		Wortbirne Flag_visible, "led1@"
get_led1:
.type get_led1, %function
		@ (  -- n ) get LED1 (blue)
@ -----------------------------------------------------------------------------
	push	{lr}
	pushdatos
	bl		BSP_getLED1
	movs	tos, r0
	pop		{pc}

@ -----------------------------------------------------------------------------
		Wortbirne Flag_visible, "led2!"
set_led2:
.type set_led2, %function
		@ ( n --  ) set LED2 (green)
@ -----------------------------------------------------------------------------
	push	{lr}
	movs	r0, tos
	drop
	bl		BSP_setLED2
	pop		{pc}

@ -----------------------------------------------------------------------------
		Wortbirne Flag_visible, "led2@"
get_led2:
.type get_led2, %function
		@ (  -- n ) get LED2 (green)
@ -----------------------------------------------------------------------------
	push	{lr}
	pushdatos
	bl		BSP_getLED2
	movs	tos, r0
	pop		{pc}

	@ -----------------------------------------------------------------------------
		Wortbirne Flag_visible, "led3!"
set_led3:
.type set_led3, %function
		@ ( n --  ) set LED3 (red)
@ -----------------------------------------------------------------------------
	push	{lr}
	movs	r0, tos
	drop
	bl		BSP_setLED3
	pop		{pc}

@ -----------------------------------------------------------------------------
		Wortbirne Flag_visible, "led3@"
get_led3:
.type get_led3, %function
		@ (  -- n ) get LED3 (red)
@ -----------------------------------------------------------------------------
	push	{lr}
	pushdatos
	bl		BSP_getLED3
	movs	tos, r0
	pop		{pc}


@ -----------------------------------------------------------------------------
		Wortbirne Flag_visible, "switch1?"
get_switch1:
.type get_switch1, %function
		@ (  -- n ) get switch1
@ -----------------------------------------------------------------------------
	push	{lr}
	pushdatos
	bl		BSP_getSwitch1
	movs	tos, r0
	pop		{pc}


@ -----------------------------------------------------------------------------
		Wortbirne Flag_visible, "switch2?"
get_switch2:
.type get_switch2, %function
		@ (  -- n ) get switch2
@ -----------------------------------------------------------------------------
	push	{lr}
	pushdatos
	bl		BSP_getSwitch2
	movs	tos, r0
	pop		{pc}

@ -----------------------------------------------------------------------------
		Wortbirne Flag_visible, "switch3?"
get_switch3:
.type get_switch3, %function
		@ (  -- n ) get switch3
@ -----------------------------------------------------------------------------
	push	{lr}
	pushdatos
	bl		BSP_getSwitch3
	movs	tos, r0
	pop		{pc}

@ -----------------------------------------------------------------------------
		Wortbirne Flag_visible, "dport!"
set_dport:
.type set_dport, %function
		@ ( n --  ) Sets the digital output port (D0 .. D15).
// void BSP_setDigitalPort(int state);
@ -----------------------------------------------------------------------------
	push	{lr}
	movs	r0, tos		// state
	drop
	bl		BSP_setDigitalPort
	pop		{pc}

@ -----------------------------------------------------------------------------
		Wortbirne Flag_visible, "dport@"
get_dport:
.type get_dport, %function
		@ (  -- n ) Gets the digital input port (D0 .. D15).
// int BSP_getDigitalPort(void);
@ -----------------------------------------------------------------------------
	push	{lr}
	pushdatos
	bl		BSP_getDigitalPort
	movs	tos, r0
	pop		{pc}


@ -----------------------------------------------------------------------------
		Wortbirne Flag_visible, "dpin!"
set_dpin:
.type set_dpin, %function
		@ ( u a --  ) Sets the digital output port pin (D0 .. D15).
// void BSP_setDigitalPin(int pin_number, int state);
@ -----------------------------------------------------------------------------
	push	{lr}
	movs	r0, tos		// pin_number
	drop
	movs	r1, tos		// state
	drop
	bl		BSP_setDigitalPin
	pop		{pc}


@ -----------------------------------------------------------------------------
		Wortbirne Flag_visible, "dpin@"
get_dpin:
.type get_dpin, %function
		@ ( a -- u ) Gets the digital input port pin (D0 .. D15).
// int BSP_getDigitalPin(int pin_number);
@ -----------------------------------------------------------------------------
	push	{lr}
	movs	r0, tos		// pin_number
	bl		BSP_getDigitalPin
	movs	tos, r0
	pop		{pc}


@ -----------------------------------------------------------------------------
		Wortbirne Flag_visible, "apin@"
get_apin:
.type get_apin, %function
		@ ( a -- u ) Gets the analog input port pin (A0 .. A5).
// int BSP_getAnalogPin(int pin_number)
@ -----------------------------------------------------------------------------
	push	{lr}
	movs	r0, tos		// pin_number
	bl		BSP_getAnalogPin
	movs	tos, r0
	pop		{pc}

@ -----------------------------------------------------------------------------
		Wortbirne Flag_visible, "vref@"
get_vref:
.type get_vref, %function
		@ (  -- u ) Get the Vref
// int BSP_getVref(void)
@ -----------------------------------------------------------------------------
	push	{lr}
	pushdatos
	bl		BSP_getVref
	movs	tos, r0
	pop		{pc}

@ -----------------------------------------------------------------------------
		Wortbirne Flag_visible, "vbat@"
get_vbat:
.type get_vbat, %function
		@ (  -- u ) Get the Vbat
// int BSP_getVbat(void)
@ -----------------------------------------------------------------------------
	push	{lr}
	pushdatos
	bl		BSP_getVbat
	movs	tos, r0
	pop		{pc}

@ -----------------------------------------------------------------------------
		Wortbirne Flag_visible, "cputemp@"
get_cputemp:
.type get_cputemp, %function
		@ (  -- u ) Get the CPU temperature
// int BSP_getCpuTemperature(void)
@ -----------------------------------------------------------------------------
	push	{lr}
	pushdatos
	bl		BSP_getCpuTemperature
	movs	tos, r0
	pop		{pc}


@ -----------------------------------------------------------------------------
		Wortbirne Flag_visible, "dmod"
set_dmod:
.type set_dmod, %function
		@ ( u a --  ) sets the pin mode: 0 in, 1 in pullup, 2 in pulldown, 3 out pushpull, 4 out open drain.
		@                                5 out pwm, 6 input capture, 7 output compare, 8 I2C
// int BSP_setDigitalPinMode(int pin_number, int mode)
@ -----------------------------------------------------------------------------
	push	{lr}
	movs	r0, tos		// pin_number
	drop
	movs	r1, tos		// mode
	drop
	bl		BSP_setDigitalPinMode
	pop		{pc}


@ -----------------------------------------------------------------------------
		Wortbirne Flag_visible, "pwmpin!"
set_pwmpin:
.type set_pwmpin, %function
		@ ( u a --  ) sets the digital output port pin (D3=3, D6=6, D9=9) to a PWM value (0..1000). Frequency is 1 kHz
// int BSP_setPwmPin(int pin_number, int value)
@ -----------------------------------------------------------------------------
	push	{lr}
	movs	r0, tos		// pin_number
	drop
	movs	r1, tos		// value
	drop
	bl		BSP_setPwmPin
	pop		{pc}


@ -----------------------------------------------------------------------------
		Wortbirne Flag_visible, "pwmprescale"
pwmprescale:
.type pwmprescale, %function
		@ ( u --  ) Sets the PWM prescale for TIMER1 (D3=3, D6=6, D9=9)
// void BSP_setPwmPrescale(int16_t value)
@ -----------------------------------------------------------------------------
	push	{lr}
	movs	r0, tos		// value
	drop
	bl		BSP_setPwmPrescale
	pop		{pc}


@ -----------------------------------------------------------------------------
		Wortbirne Flag_visible, "wait-alarm"
wait_alarm:		@ ( --  ) Wait for alarm A
.type wait_alarm, %function
// void RTC_waitAlarmA()
@ -----------------------------------------------------------------------------
	push	{lr}
	bl		RTC_waitAlarmA
	pop		{pc}


@ -----------------------------------------------------------------------------
		Wortbirne Flag_visible, "alarm!"
set_alarm:
.type set_alarm, %function
		@ ( n1 n2 n3 --  ) sets the alarm
// void RTC_setAlarmA(int hour, int minute, int second)
@ -----------------------------------------------------------------------------
	push	{lr}
	movs	r2, tos		// n3 second
	drop
	movs	r1, tos		// n2 minute
	drop
	movs	r0, tos		// n3 hour
	drop
	bl		RTC_setAlarmA
	pop		{pc}


@ -----------------------------------------------------------------------------
		Wortbirne Flag_visible, "ICOCprescale"
ICOCprescale:
.type ICOCprescale, %function
		@ ( u -- )   Sets the input capture / output compare prescale for TIMER2.
		@            default 32 -> 32 MHz / 32 = 1 MHz, timer resolution 1 us
// void BSP_setPrescaleICOC(uint32_t prescale);
@ -----------------------------------------------------------------------------
	push	{lr}
	movs	r0, tos		// prescale
	drop
	bl		BSP_setPrescaleICOC
	pop		{pc}


@ -----------------------------------------------------------------------------
		Wortbirne Flag_visible, "ICOCperiod!"
set_ICOCperiod:
.type set_ICOCperiod, %function
		@ ( u -- )    Sets the input capture / output compare (TIMER2) period.
		@             default $FFFFFFFF (4'294'967'295).
        @             When the up counter reaches the period, the counter is set to 0.
        @              For prescale 32 the maximum time is about 1 h 11 m
// void BSP_setPeriodICOC(uint32_t period);
@ -----------------------------------------------------------------------------
	push	{lr}
	movs	r0, tos		// period
	drop
	bl		BSP_setPeriodICOC
	pop		{pc}


@ -----------------------------------------------------------------------------
		Wortbirne Flag_visible, "ICOCcount!"
set_ICOCcount:
.type set_ICOCcount, %function
		@ ( u -- )    Sets the input capture / output compare counter for TIMER2
// void BSP_setCounterICOC(uint32_t count);
@ -----------------------------------------------------------------------------
	push	{lr}
	movs	r0, tos		// count
	drop
	bl		BSP_setCounterICOC
	pop		{pc}


@ -----------------------------------------------------------------------------
		Wortbirne Flag_visible, "ICOCcount@"
get_ICOCcount:
.type get_ICOCcount, %function
		@ ( -- u )    Gets the input capture / output compare counter for TIMER2
// uint32_t BSP_getCounterICOC(void);
@ -----------------------------------------------------------------------------
	push	{lr}
	pushdatos
	bl		BSP_getCounterICOC
	movs	tos, r0		// return value
	pop		{pc}


@ -----------------------------------------------------------------------------
		Wortbirne Flag_visible, "ICOCstart"
ICOCstart:
.type ICOCstart, %function
		@ ( -- )      Starts the ICOC period
// void BSP_startPeriodICOC(void) {
@ -----------------------------------------------------------------------------
	push	{lr}
	bl		BSP_startPeriodICOC
	pop		{pc}


@ -----------------------------------------------------------------------------
		Wortbirne Flag_visible, "ICOCstop"
ICOCstop:
.type ICOCstop, %function
		@ ( -- )      Stops the ICOC period
// void BSP_stopPeriodICOC(void) {
@ -----------------------------------------------------------------------------
	push	{lr}
	bl		BSP_stopPeriodICOC
	pop		{pc}


@ -----------------------------------------------------------------------------
		Wortbirne Flag_visible, "OCmod"
OCmod:
.type OCmod, %function
		@ ( u a -- )  Sets for pin a the OC mode u  0 frozen, 1 active level on match,
		@             inactive level on match, 3 toggle on match
        @             4 forced active, 5 forced inactive
// void BSP_setModeOC(int pin_number, uint32_t mode);
@ -----------------------------------------------------------------------------
	push	{lr}
	movs	r0, tos		// pin_number
	drop
	movs	r1, tos		// mode
	drop
	bl		BSP_setModeOC
	pop		{pc}


@ -----------------------------------------------------------------------------
		Wortbirne Flag_visible, "OCstart"
OCstart:
.type OCstart, %function
		@ ( u a -- )  Starts the output compare mode for pin a with pulse u
// void BSP_startOC(int pin_number, uint32_t pulse);
@ -----------------------------------------------------------------------------
	push	{lr}
	movs	r0, tos		// pin_number
	drop
	movs	r1, tos		// pulse
	drop
	bl		BSP_startOC
	pop		{pc}


@ -----------------------------------------------------------------------------
		Wortbirne Flag_visible, "OCstop"
OCstop:
.type OCstop, %function
		@ ( a -- )    Stops output compare for pin a
// void BSP_stopOC(int pin_number);
@ -----------------------------------------------------------------------------
	push	{lr}
	movs	r0, tos		// pin_number
	drop
	bl		BSP_stopOC
	pop		{pc}


@ -----------------------------------------------------------------------------
		Wortbirne Flag_visible, "ICstart"
ICstart:
.type ICstart, %function
		@ ( u -- )    Starts input capture u: 0 rising edge, 1 falling edge, 2 both edges
// void BSP_startIC(uint32_t mode);
@ -----------------------------------------------------------------------------
	push	{lr}
	movs	r0, tos		// mode
	drop
	bl		BSP_startIC
	pop		{pc}


@ -----------------------------------------------------------------------------
		Wortbirne Flag_visible, "ICstop"
ICstop:
.type ICstop, %function
		@ ( -- )      Stops input capture
// void BSP_stopIC(void);
@ -----------------------------------------------------------------------------
	push	{lr}
	bl		BSP_stopIC
	pop		{pc}


@ -----------------------------------------------------------------------------
		Wortbirne Flag_visible, "waitperiod"
waitperiod:
.type waitperiod, %function
		@ ( -- )      wait for the end of the TIMER2 period
// void BSP_waitPeriod(void);
@ -----------------------------------------------------------------------------
	push	{lr}
	bl		BSP_waitPeriod
	pop		{pc}


@ -----------------------------------------------------------------------------
		Wortbirne Flag_visible, "OCwait"
OCwait:
.type OCwait, %function
		@ ( a -- )    wait for the end of output capture pin a
// void BSP_waitOC(int pin_number);
@ -----------------------------------------------------------------------------
	push	{lr}
	movs	r0, tos		// pin_number
	drop
	bl		BSP_waitOC
	pop		{pc}


@ -----------------------------------------------------------------------------
		Wortbirne Flag_visible, "ICwait"
		@ ( u -- u )    wait for the end of input capture, returns counter u
ICwait:
.type ICwait, %function
// uint32_t BSP_waitIC(uint32_t timeout);
@ -----------------------------------------------------------------------------
	push	{lr}
	movs	r0, tos		// timeout
	bl		BSP_waitIC
	movs	tos, r0		// return value
	pop		{pc}


@ -----------------------------------------------------------------------------
		Wortbirne Flag_visible, "EXTImod"
		@ ( u a --  )    Sets for pin a the EXTI mode u: 0 rising edge, 1 falling edge, 2 both edges, 3 none
EXTImod:
.type EXTImod, %function
// void BSP_setModeEXTI(int pin_number, uint32_t mode)
@ -----------------------------------------------------------------------------
	push	{lr}
	movs	r0, tos		// pin_number
	drop
	movs	r1, tos		// mode
	drop
	bl		BSP_setModeEXTI
	pop		{pc}


@ -----------------------------------------------------------------------------
		Wortbirne Flag_visible, "EXTIwait"
		@ ( u a --  u )    Waits for EXTI line (interrupt driven by port pin edge)
EXTIwait:
.type EXTIwait, %function
// void BSP_waitEXTI(int pin_number, int32_t timeout)
@ -----------------------------------------------------------------------------
	push	{lr}
	movs	r0, tos		// pin_number
	drop
	movs	r1, tos		// timeout
	bl		BSP_waitEXTI
	movs	tos, r0		// return value
	pop		{pc}


	// I2C
	// ***

@ -----------------------------------------------------------------------------
		Wortbirne Flag_visible, "I2Cget"
I2Cget:
.type I2Cget, %function
		@ ( a size -- ) Get a message
// int IIC_getMessage(uint8_t *RxBuffer, uint32_t RxSize, uint16_t dev)
@ -----------------------------------------------------------------------------
	push	{lr}
	movs	r2, tos			// dev
	drop
	movs	r1, tos			// RxSize
	drop
	movs	r0, tos			// *RxBuffer
	drop
	bl		IIC_getMessage
	pop		{pc}

@ -----------------------------------------------------------------------------
		Wortbirne Flag_visible, "I2Cput"
I2Cput:
.type I2Cput, %function
		@ ( a size --  ) Put a message
// int IIC_putMessage(uint8_t *TxBuffer, uint32_t TxSize, uint16_t dev)
@ -----------------------------------------------------------------------------
	push	{lr}
	movs	r2, tos			// dev
	drop
	movs	r1, tos			// TxSize
	drop
	movs	r0, tos			// *TxBuffer
	drop
	bl		IIC_putMessage
	pop		{pc}

@ -----------------------------------------------------------------------------
		Wortbirne Flag_visible, "I2Cputget"
I2Cputget:
.type I2Cputget, %function
		@ ( a size1 size2 dev --  ) Put and get a message
// int IIC_putGetMessage(uint8_t *TxRxBuffer, uint32_t TxSize, uint32_t RxSize, uint16_t dev)
@ -----------------------------------------------------------------------------
	push	{lr}
	movs	r3, tos			// dev
	drop
	movs	r2, tos			// RxSize
	drop
	movs	r1, tos			// TxSize
	drop
	movs	r0, tos			// *TxRxBuffer
	drop
	bl		IIC_putGetMessage
	pop		{pc}


	// SPI
	// ***

@ -----------------------------------------------------------------------------
	   Wortbirne Flag_visible, "SPIget"
SPIget:
.type SPIget, %function
	   @ ( a size -- ) Get a message
// int RTSPI_ReadData(const uint8_t *Data, uint16_t DataLength);
@ -----------------------------------------------------------------------------
	push	{lr}
	movs	r1, tos			// DataLength
	drop
	movs	r0, tos			// *Data
	drop
	bl		RTSPI_ReadData
	pop		{pc}

@ -----------------------------------------------------------------------------
		Wortbirne Flag_visible, "SPIput"
SPIput:
.type SPIput, %function
		@ ( a size --  ) Put a message
// int RTSPI_WriteData(const uint8_t *Data, uint16_t DataLength);
@ -----------------------------------------------------------------------------
	push	{lr}
	movs	r1, tos			// DataLength
	drop
	movs	r0, tos			// *Data
	drop
	bl		RTSPI_WriteData
	pop		{pc}

@ -----------------------------------------------------------------------------
		Wortbirne Flag_visible, "SPIputget"
SPIputget:
.type SPIputget, %function
		@ ( a1 a2 size --  ) Put and get a message
// int RTSPI_WriteReadData(const uint8_t *DataIn, uint8_t *DataOut, uint16_t DataLength);
@ -----------------------------------------------------------------------------
	push	{lr}
	movs	r2, tos			// DataLength
	drop
	movs	r1, tos			// *DataOut
	drop
	movs	r0, tos			// *DataIn
	drop
	bl		RTSPI_WriteReadData
	pop		{pc}

@ -----------------------------------------------------------------------------
		Wortbirne Flag_visible, "SPImutex"
SPImutex:
.type SPImutex, %function
		@ ( -- a ) Get the SPI mutex address
// uint32_t* RTSPI_getMutex(void)
@ -----------------------------------------------------------------------------
	push	{lr}
	pushdatos
	bl		RTSPI_getMutex
	movs	tos, r0
	pop		{pc}

@ -----------------------------------------------------------------------------
	Wortbirne Flag_visible, "watchdog"
watchdog:
.type watchdog, %function
	@ ( -- )      activate watchdog
// void WATCHDOG_activate(void);
@ -----------------------------------------------------------------------------
	push	{lr}
	bl		WATCHDOG_activate
	pop		{pc}

@ -----------------------------------------------------------------------------
	Wortbirne Flag_visible, "watchdog?"
get_watchdog_bitten:
.type get_watchdog_bitten, %function
	@ ( -- flag )      Has the WATCHDOG bitten?
// int WATCHDOG_bitten(void);
@ -----------------------------------------------------------------------------
	push	{lr}
	pushdatos
	bl		WATCHDOG_bitten
	cmp		r0, #0
	beq		1f
	ldr		r0, =-1	// true
1:
	movs	tos, r0
	pop		{pc}

@ -----------------------------------------------------------------------------
	Wortbirne Flag_visible, "watchdog#"
get_watchdog_bites:
.type get_watchdog_bites, %function
	@ ( -- u )      How many times has the watchdog bitten since cold startup?
// int WATCHDOG_bites(void);
@ -----------------------------------------------------------------------------
	push	{lr}
	pushdatos
	bl		WATCHDOG_bites
	movs	tos, r0			// bites
	pop		{pc}

@ -----------------------------------------------------------------------------
	Wortbirne Flag_visible, "watchdog@"
get_watchdog_adr:
.type get_watchdog_adr, %function
	@ ( -- a )      How many times has the watchdog bitten since cold startup?
// int WATCHDOG_adr(void);
@ -----------------------------------------------------------------------------
	push	{lr}
	pushdatos
	bl		WATCHDOG_adr
	movs	tos, r0			// address
	pop		{pc}


@ -----------------------------------------------------------------------------
	Wortbirne Flag_visible, "assert"
assert:
.type assert, %function
	@ ( -- u )      How many asserts occurred since cold startup?
// int ASSERT_getCount(void);
@ -----------------------------------------------------------------------------
	push	{lr}
	pushdatos
	bl		ASSERT_getCount
	movs	tos, r0			// count
	pop		{pc}



@ -----------------------------------------------------------------------------
	Wortbirne Flag_visible, "assert?"
get_assert:
.type get_assert, %function
	@ ( -- flag )      ASSERT occurred since cold startup?
// int ASSERT_occurred(void);
@ -----------------------------------------------------------------------------
	push	{lr}
	pushdatos
	bl		ASSERT_occurred
	cmp		r0, #0
	beq		1f
	ldr		r0, =-1	// true
1:
	movs	tos, r0
	pop		{pc}

@ -----------------------------------------------------------------------------
	Wortbirne Flag_visible, "assert#"
get_assert_count:
.type get_assert_count, %function
	@ ( -- u )      How many asserts occurred since cold startup?
// int ASSERT_getCount(void);
@ -----------------------------------------------------------------------------
	push	{lr}
	pushdatos
	bl		ASSERT_getCount
	movs	tos, r0			// count
	pop		{pc}

@ -----------------------------------------------------------------------------
	Wortbirne Flag_visible, "assert@"
get_assert_adr:
.type get_assert_adr, %function
	@ ( -- u1 u2 )      Assert number u1 and parameter u2 e.g. address where the assert occurred
// int ASSERT_getId(void);  int ASSERT_getParam(void);
@ -----------------------------------------------------------------------------
	push	{lr}
	pushdatos
	bl		ASSERT_getId
	movs	tos, r0			// ID
	pushdatos
	bl		ASSERT_getParam
	movs	tos, r0			// Parameter
	pop		{pc}

@ -----------------------------------------------------------------------------
	Wortbirne Flag_visible, ".assert"
print_assert:
.type print_assert, %function
	@ ( u --  )      Print assert message
// char* ASSERT_getMsg(int index);
@ -----------------------------------------------------------------------------
	push	{lr}
	movs	r0, tos			// u
	bl		ASSERT_getMsg
	movs	tos, r0			// string
	bl		fs_strlen
	bl		stype
	pop		{pc}


@ -----------------------------------------------------------------------------
    Wortbirne Flag_visible, "FusVersion"
FusVersion:
.type FusVersion, %function
    @ ( -- u ) Get FUS version
// int APP_BLE_getFusVersion(void)
@ -----------------------------------------------------------------------------
	push	{lr}
	pushdatos
	bl		APP_BLE_getFusVersion
	movs	tos, r0
	pop		{pc}

@ -----------------------------------------------------------------------------
    Wortbirne Flag_visible, "StackVersion"
StackVersion:
.type StackVersion, %function
    @ ( -- u ) Get Stack version
// int APP_BLE_getStackVersion(void)
@ -----------------------------------------------------------------------------
	push	{lr}
	pushdatos
	bl		APP_BLE_getStackVersion
	movs	tos, r0
	pop		{pc}

@ -----------------------------------------------------------------------------
	Wortbirne Flag_visible, "+sysled"
set_sysled:
.type set_sysled, %function
	@ ( flags -- ) Set the system LED
// void BSP_setSysLED(int status);
@ -----------------------------------------------------------------------------
	push	{lr}
	movs	r0, tos
	drop
	bl		BSP_setSysLED
	pop		{pc}

@ -----------------------------------------------------------------------------
	Wortbirne Flag_visible, "-sysled"
clear_sysled:
.type clear_sysled, %function
	@ ( flags -- ) Clear the system LED
// void BSP_clearSysLED(int status);
@ -----------------------------------------------------------------------------
	push	{lr}
	movs	r0, tos
	drop
	bl		BSP_clearSysLED
	pop		{pc}


// POWER words only if needed
#if MECRISP_POWER == 1

@ -----------------------------------------------------------------------------
	Wortbirne Flag_visible, "shutdown"
shutdown:
.type shutdown, %function
	@ ( --  )      Halt (power off) the MCU and wait for wake up
// void POWER_halt(void);
@ -----------------------------------------------------------------------------
	bl		POWER_halt
	pop		{pc}


@ -----------------------------------------------------------------------------
	Wortbirne Flag_visible, "halt?"
get_halt:
.type get_halt, %function
	@ ( -- flags ) Get power switch for halt
// int POWER_getSwitch()
@ -----------------------------------------------------------------------------
	push	{lr}
	pushdatos
	bl		POWER_getSwitch
	movs	tos, r0
	pop		{pc}

@ -----------------------------------------------------------------------------
	Wortbirne Flag_visible, "halt!"
set_halt:
.type set_halt, %function
	@ ( flags -- ) Set power switch for halt
// int POWER_setSwitch()
@ -----------------------------------------------------------------------------
	push	{lr}
	movs	r0, tos
	drop
	bl		POWER_setSwitch
	pop		{pc}

#endif // POWER

// DCC words only if needed
#if MECRISP_DCC == 1

@ -----------------------------------------------------------------------------
	Wortbirne Flag_visible, "DCCstart"
dccstart:
	@ ( -- )  start DCC
// void DCC_start(void);
@ -----------------------------------------------------------------------------
	push	{lr}
	bl		DCC_start
	pop		{pc}


@ -----------------------------------------------------------------------------
	Wortbirne Flag_visible, "DCCstop"
dccstop:
	@ ( -- ) stop DCC
// void DCC_stop(void)
@ -----------------------------------------------------------------------------
	push	{lr}
	bl		DCC_stop
	pop		{pc}


@ -----------------------------------------------------------------------------
	Wortbirne Flag_visible, "DCCstate!"
store_dccstate:
	@ ( f u -- ) store state f to DCC slot u
// void DCC_setState(int slot, int state);
@ -----------------------------------------------------------------------------
	push	{lr}
	movs	r0, tos		// u -> slot
	drop
	movs	r1, tos		// f -> state
	drop
	bl		DCC_setState
	pop		{pc}


@ -----------------------------------------------------------------------------
	Wortbirne Flag_visible, "DCCstate@"
fetch_dccstate:
	@ ( u -- f ) fetch state f from DCC slot u
// int DCC_getState(int slot);
@ -----------------------------------------------------------------------------
	push	{lr}
	movs	r0, tos		// u -> slot
	bl		DCC_getState
	movs	tos, r0		// return -> f
	pop		{pc}


@ -----------------------------------------------------------------------------
	Wortbirne Flag_visible, "DCCaddress!"
store_dccaddress:
	@ ( u1 u2 -- ) store address u1 to DCC slot u2
// void DCC_setAddress(int slot, int address);
@ -----------------------------------------------------------------------------
	push	{lr}
	movs	r0, tos		// u2 -> slot
	drop
	movs	r1, tos		// u1 -> address
	drop
	bl		DCC_setAddress
	pop		{pc}


@ -----------------------------------------------------------------------------
	Wortbirne Flag_visible, "DCCaddress@"
fetch_dccaddress:
	@ ( u1 -- u2 ) fetch address u2 from DCC slot u1
// int DCC_getAddress(int slot);
@ -----------------------------------------------------------------------------
	push	{lr}
	movs	r0, tos		// u1 -> slot
	bl		DCC_getAddress
	movs	tos, r0		// return -> u2
	pop		{pc}


@ -----------------------------------------------------------------------------
	Wortbirne Flag_visible, "DCCspeed!"
store_dccspeed:
	@ ( u1 u2 -- ) store speed u1 to DCC slot u2
// void DCC_setSpeed(int slot, int speed);
@ -----------------------------------------------------------------------------
	push	{lr}
	movs	r0, tos		// u2 -> slot
	drop
	movs	r1, tos		// u1 -> speed
	drop
	bl		DCC_setSpeed
	pop		{pc}


@ -----------------------------------------------------------------------------
	Wortbirne Flag_visible, "DCCspeed@"
fetch_dccspeed:
	@ ( u1 -- u2 ) fetch speed u2 from DCC slot u1
// int DCC_getSpeed(int slot);
@ -----------------------------------------------------------------------------
	push	{lr}
	movs	r0, tos		// u1 -> slot
	bl		DCC_getSpeed
	movs	tos, r0		// return -> u2
	pop		{pc}


@ -----------------------------------------------------------------------------
	Wortbirne Flag_visible, "DCCdirection!"
store_dccdirection:
	@ ( u1 u2 -- ) store direction u1 to DCC slot u2
// void DCC_setDirection(int slot, int direction);
@ -----------------------------------------------------------------------------
	push	{lr}
	movs	r0, tos		// u2 -> slot
	drop
	movs	r1, tos		// u1 -> direction
	drop
	bl		DCC_setDirection
	pop		{pc}


@ -----------------------------------------------------------------------------
	Wortbirne Flag_visible, "DCCdirection@"
fetch_dccdirection:
	@ ( u1 -- u2 ) fetch direction u2 from DCC slot u1
// int DCC_getDirection(int slot);
@ -----------------------------------------------------------------------------
	push	{lr}
	movs	r0, tos		// u1 -> slot
	bl		DCC_getDirection
	movs	tos, r0		// return -> u2
	pop		{pc}


@ -----------------------------------------------------------------------------
	Wortbirne Flag_visible, "DCCfunction!"
store_dccfunction:
	@ ( u1 u2 -- ) store function u1 to DCC slot u2
// void DCC_setFunction(int slot, int function);
@ -----------------------------------------------------------------------------
	push	{lr}
	movs	r0, tos		// u2 -> slot
	drop
	movs	r1, tos		// u1 -> function
	drop
	bl		DCC_setFunction
	pop		{pc}


@ -----------------------------------------------------------------------------
	Wortbirne Flag_visible, "-DCCfunction!"
reset_dccfunction:
	@ ( u1 u2 -- ) store (reset) function u1 to DCC slot u2
// void DCC_resetFunction(int slot, int function);
@ -----------------------------------------------------------------------------
	push	{lr}
	movs	r0, tos		// u2 -> slot
	drop
	movs	r1, tos		// u1 -> function
	drop
	bl		DCC_resetFunction
	pop		{pc}


@ -----------------------------------------------------------------------------
	Wortbirne Flag_visible, "DCCfunction@"
fetch_dccfunction:
	@ ( u1 -- u2 ) fetch function u2 from DCC slot u1
// int DCC_getFunction(int slot);
@ -----------------------------------------------------------------------------
	push	{lr}
	movs	r0, tos		// u1 -> slot
	bl		DCC_getFunction
	movs	tos, r0		// return -> u2
	pop		{pc}


@ -----------------------------------------------------------------------------
	Wortbirne Flag_visible, "DCCaccessory!"
store_dccaccessory:
	@ ( f1 f2 n -- ) control basic accessory on linear address n, activate f1, direction f2
// void DCC_controlAccessory(int address, int activate_D, int direction_R)
@ -----------------------------------------------------------------------------
	push	{lr}
	movs	r0, tos		// n -> address
	drop
	movs	r2, tos		// f2 -> direction
	drop
	movs	r1, tos		// f1 -> activate
	drop
	bl		DCC_controlAccessory
	pop		{pc}


#endif // DCC


@ -----------------------------------------------------------------------------
	Wortbirne Flag_visible, "PocketPowerPack"
PocketPowerPack:
	@ ( -- flag ) t PPP application
@ -----------------------------------------------------------------------------
	push	{lr}
#if MECRISP_POCKET_POWER_PACK
	pushdaconst -1
#else
	pushdaconst 0
#endif
	pop		{pc}

@ -----------------------------------------------------------------------------
	Wortbirne Flag_visible, "4thCalculator"
forthCalculator:
	@ ( -- flag ) t 4th calculator application
@ -----------------------------------------------------------------------------
	push	{lr}
#if MECRISP_4TH_CALCULATOR
	pushdaconst -1
#else
	pushdaconst 0
#endif
	pop		{pc}
