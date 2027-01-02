/**
 *  @brief
 *      MecrispCube configuration
 *  
 *      Used in C and assembler source files.     
 *  @file
 *      mecrisp.h
 *  @author
 *      Peter Schmid, peter@spyr.ch
 *  @date
 *      2026-12-26
 *  @remark
 *      Language: C, STM32CubeIDE GCC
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
 
/* Define to prevent recursive inclusion -------------------------------------*/
#ifndef MECRISP_H
#define MECRISP_H

// MCU Type
// ********

#define MECRISP_MCU_TYPE		    "STM32WB"
#define MECRISP_RAM_FLASH_SIZE	    "63/128"


// Board Type
// **********

#define MECRISP_BOARD_TYPE_NUCLEO 	1       // Nucleo and Dongle
#define MECRISP_BOARD_TYPE_DISCO	  2       // Discovery (WB5M) 
#define MECRISP_BOARD_TYPE_FEATHER	3       // Feather
#define MECRISP_BOARD_TYPE_FIREFLY	4       // Firefly
#define MECRISP_BOARD_TYPE_FLIPPER	5       // Flipper Zero
#define MECRISP_BOARD_TYPE_KATYDID	4       // Katydid

#define MECRISP_BOARD_TYPE			MECRISP_BOARD_TYPE_NUCLEO


// Console Redirection
// *******************

#define MECRISP_UART_TERMINAL 		1       // Serial Port
#define MECRISP_CDC_TERMINAL		  2       // USB-CDC
#define MECRISP_CRS_TERMINAL		  3       // BLE CR-Service
#define MECRISP_CDC_NULL_TERMINAL	4	      // cdc-key and null-emit

#define MECRISP_DEFAULT_TERMINAL    MECRISP_CDC_TERMINAL


// Display and other modules
// *************************

#define MECRISP_OLED                1       // OLED display
#define MECRISP_MIP                 0   	  // MIP display
#define MECRISP_LCDISPLAY           0       // LCD display
#define MECRISP_PLEX                1   	  // PLEX display
#define MECRISP_EPD                 0       // EPD display
#define MECRISP_QUAD                0       // QUAD display
#define MECRISP_FPU_IP              1       // Floating Point Unit
#define MECRISP_BUTTON              1       // additional buttons
#define MECRISP_BUTTON_MATRIX       0       // Button matrix e.g. for calculator
#define MECRISP_POWER               0       // low power support
#define MECRISP_SERIAL_FLASH        0       // Serial Flash 
#define MECRISP_SD_DRIVE            0      	// SD drive
#define MECRISP_DCC                 1       // Digital Command Control (model railroad)
#define MECRISP_NEOPIXEL            0       // Use neopixel for system LED


// Greeting Message
// ****************

#ifdef DEBUG
#define MECRISP_CUBE_TAG            "1.7.1 deb"
#else
#define MECRISP_CUBE_TAG            "1.7.1 rel"
#endif

#define MECRISP_BOARD_TYPE_NUCLEO 	1       // Nucleo and Dongle
#define MECRISP_BOARD_TYPE_DISCO	  2       // Discovery (WB5M) 
#define MECRISP_BOARD_TYPE_FEATHER	3       // Feather
#define MECRISP_BOARD_TYPE_FIREFLY	4       // Firefly
#define MECRISP_BOARD_TYPE_FLIPPER	5       // Flipper Zero
#define MECRISP_BOARD_TYPE_KATYDID	4       // Katydid

#define MECRISP_BOARD_TYPE			MECRISP_BOARD_TYPE_NUCLEO


#if MECRISP_BOARD_TYPE == MECRISP_BOARD_TYPE_DISCO
  #define MECRISP_BOARD 			"Discovery"
#elif MECRISP_BOARD_TYPE == MECRISP_BOARD_TYPE_FEATHER
  #define MECRISP_BOARD 			"Feather"
#elif MECRISP_BOARD_TYPE == MECRISP_BOARD_TYPE_FIREFLY
  #define MECRISP_BOARD 			"Firefly"
#elif MECRISP_BOARD_TYPE == MECRISP_BOARD_TYPE_FLIPPER
  #define MECRISP_BOARD 			"Flipper"
#elif MECRISP_BOARD_TYPE == MECRISP_BOARD_TYPE_KATYDID
  #define MECRISP_BOARD 			"Katydid"
#else
  #define MECRISP_BOARD 			"Nucleo"
#endif

#define MECRISP_CUBE_VERSION        "Mecrisp-Cube " MECRISP_CUBE_TAG \
                                    " for " MECRISP_MCU_TYPE " " MECRISP_BOARD ", " \
                                    MECRISP_RAM_FLASH_SIZE " KiB RAM/FLASH dictionary "\
                                    "(C) 2026 peter@spyr.ch\n"


// Start-Up Script
// ***************

#define MECRISP_RC_LOCAL            1
#define MECRISP_RC_LOCAL_FILE       "0:/etc/rc.local"


// Applications
// ************

#define MECRISP_4TH_CALCULATOR      0
#define MECRISP_POCKET_POWER_PACK   1

#define MECRISP_4TH_MSG             "4TH Calculator\n--------------\n"
#define MECRISP_PPP_MSG             "Pocket Power Pack\n-----------------\n"

#endif /* MECRISP_H */
