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


// Console Redirection
// *******************

#define MECRISP_UART_TERMINAL 		1
#define MECRISP_CDC_TERMINAL		2
#define MECRISP_CRS_TERMINAL		3
#define MECRISP_CDC_NULL_TERMINAL	4	// cdc-key and null-emit

#define MECRISP_DEFAULT_TERMINAL    MECRISP_CDC_TERMINAL

// Display and other modules
// *************************

#define MECRISP_OLED                1       // OLED display
#define MECRISP_MIP                 0   	// MIP display
#define MECRISP_LCDISPLAY           0       // LCD display
#define MECRISP_PLEX                1   	// PLEX display
#define MECRISP_EPD                 0       // EPD display
#define MECRISP_QUAD                0       // QUAD display
#define MECRISP_FPU_IP              1       // Floating Point Unit
#define MECRISP_BUTTON              1       // additional buttons
#define MECRISP_BUTTON_MATRIX       0       // Button matrix e.g. for calculator
#define MECRISP_POWER               1       // low power support
#define MECRISP_SD_DRIVE            0      	// SD drive
#define MECRISP_DCC                 1       // Digital Command Control (model railroad)

#define MECRISP_4TH_CALCULATOR      0
#define MECRISP_POCKET_POWER_PACK   1

// Board Type
// **********

#define MECRISP_BOARD_TYPE_UNO	 	1
#define MECRISP_BOARD_TYPE_MKR		2
#define MECRISP_BOARD_TYPE_FEATHER	3
#define MECRISP_BOARD_TYPE_FIREFLY	4
#define MECRISP_BOARD_TYPE_FLIPPER	5

#define MECRISP_BOARD_TYPE			MECRISP_BOARD_TYPE_UNO

// MCU Type
// ********

#define MECRISP_MCU_TYPE		    "STM32WB"
#define MECRISP_BOARD 			    "Nucleo"
#define MECRISP_RAM_FLASH_SIZE	    "63/128"

// Greeting Message
// ****************

#ifdef DEBUG
#define MECRISP_CUBE_TAG            "1.7.1 deb"
#else
#define MECRISP_CUBE_TAG            "1.7.1 rel"
#endif

#define MECRISP_CUBE_VERSION        "Mecrisp-Cube " MECRISP_CUBE_TAG \
                                    " for " MECRISP_MCU_TYPE " " MECRISP_BOARD ", " \
                                    MECRISP_RAM_FLASH_SIZE " KiB RAM/FLASH dictionary "\
                                    "(C) 2026 peter@spyr.ch\n"


#define MECRISP_RC_LOCAL            0
#define MECRISP_RC_LOCAL_FILE       "0:/etc/rc.local"

#define MECRISP_4TH_MSG             "4TH Calculator\n--------------\n"
#define MECRISP_PPP_MSG             "Pocket Power Pack\n-----------------\n"

#endif /* MECRISP_H */
