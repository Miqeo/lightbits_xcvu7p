# Lightbits PCIe accelerator reverse engineering effort

![](/images/overall/IMG_3414.JPG)

## Preface

This effort is concentrated on reverse engineering of the Lightbits LBASSY0021 Xilinx Virtex Ultrascale+ XCVU7P FLVB2104AAZ FPGA in the form of the PCIe x16 low profile board, its peripherals and subsequent use of them.

## Support

Since July 24th the OpenFPGALoader project supports this board and its chip in programming and flashing of QSPI flash via my contribution. (https://github.com/trabucayre/openFPGALoader/pull/695)

The generic flash command looks like so:

```
openFPGALoader -f -c <programmer of your choosing> --bulk-erase --fpga-part xcvu7p-flvb2104
```
with the added constraints parameters of the flash chip in the xdc:

```
set_property CONFIG_MODE SPIx4 [current_design]
set_property BITSTREAM.CONFIG.SPI_BUSWIDTH 4 [current_design]
set_property BITSTREAM.CONFIG.CONFIGRATE 85.0 [current_design]
set_property BITSTREAM.CONFIG.SPI_FALL_EDGE YES [current_design]
set_property BITSTREAM.CONFIG.SPI_32BIT_ADDR YES [current_design]
```

## Programming

The initial assessment of the programming interface was done and yelded the table below. The pinout is similar in nature to the 14-pin interface used in the Xilinx programmators. 

The board was successfully programmed with a mock logic to test wheter the interface if fully functional, as well as whether the board is not locked in some way that would halt its further use. 

| Role | Pin number (latch side) | Pin number | Role |
|-|-|-|-|
|   GND |	    1 |	    2 |	    VCC sense |
|   GND |	    3 |	    4 |     TMS |
|   GND |	    5 |	    6 |     TCK |
|   GND |	    7 |	    8 |     TDO |
|   GND |       9 |	    10 |    TDI |
|   GND |	    11 |    12 |    NC |
|   GND |	    13 |    14 |	UNKNOWN |
|   GND |	    15 |	16 |	UNKNOWN |
|   UNKNOWN |	    17 |	18 |	UNKNOWN |
|   NC |	19 |	20 |	NC |

![](/images/overall/IMG_3410.JPG)

*Board programming header*

The response from the board after connecting it to a JTAG probe and using Openocd was correct and was in line with what chip is present on this board as per the [UltraScale Architecture Configuration User Guide (UG570)](https://docs.amd.com/api/khub/maps/ioE1QkNEnAQuonKQY6T3pg/attachments/oSt8I_xWTUZb2SISl9jrPw-ioE1QkNEnAQuonKQY6T3pg/content?download=true&locationValue=reader). 

```
Info : usb blaster interface using libftdi
Info : This adapter doesn't support configurable speed
Info : JTAG tap: XCVU7P.tap tap/device found: 0x14b29093 (mfg: 0x049 (Xilinx), part: 0x4b29, ver: 0x1)
```
![](/images/programming/ug570_configuration_table.png)

*JTAG and IDCODE table of contents*

## Clock source

To test the clock source and to get to know its frequency, a test pad was selected to output a certain frequency. On this board, an unpopulated clock footprint was used; it included an exposed pin **AL27** with the name of IO_L24P_T3U_N10_EMCCLK_65. This pin was highlighted with its associated path.

![](/images/overall/IMG_3415.JPG)

*Selected test point (red arrow) as a part of the unused crystal circuit, tested clock is visible in the upper-left corner*

The pin was a type of general I/O, and thus it could be used to verify that the clock source was working. The correct differential pair is made out of pins **AY30**, **BA30** (positive, negative). The final pulse is confirmed to be 100 MHz based on the output of the logic creating a basic clock counter of 1 Hz.

![](/images/programming/probe_clock.png)

*An excerpt from the logic analysis software showing a correct 1 Hz output*

## General purpose I/O derivation

I used a simple universal asynchronous transmitter, sending a unique number for each of the GPIO pins available in this footprint, 702 in total. The pin description effort is ongoing and the current state can be seen in this [constraints file](lightbits.xdc).

## Memory onboard

The accelerator is equipped with 10 GiB of DDR 4 memmory of which 2GiB are configured for lower part of DQ lines - similar to ECC. The pinout is available in the [constraints file](lightbits.xdc) and the configuration file for Vivado is worked on.

The memory pinout is split between the two channels *mem_1* and *mem_2* the below list memory buses.

| List | Range |
|-|-|
| mem_x_addr | 0 - 19 |
| mem_x_nudm | 0 - 4 |
| mem_x_nldm | 0 - 4 |
| mem_x_udqsc | 0 - 4 |
| mem_x_udqst | 0 - 4 |
| mem_x_ldqsc | 0 - 4 |
| mem_x_ldqst | 0 - 4 |
| mem_x_dq | 0 - 71 |

## Components onboard

The board itself features multiple packages that play a role in power management, memory, and clocking. Some elements are yet to be identified and catalogued.

| Integrated circuit marking | Image | Part number | Descritpion |
|-|-|-|-|
| 1000000 DCP1838 05U9 | ![](/images/ics/DCP1838.jpg) | | Probably Abracon ASEMP series 100 MHz differential MEMS clock oscillator |
| 32Y 849W S102I | ![](/images/ics/32Y849W.jpg) | 8P34S1102 | 1:2 LVDS 1.8V/2.5V Fanout Buffer for 1PPS and High-Speed Clocks |
| 1TIR 91J | ![](/images/ics/1TIR.JPG) | | Unknown |
| 7BDS | ![](/images/ics/7DBS.JPG) | PCA9306DCUX | PCA9306 Dual Bidirectional I2C Bus and SMBus Voltage-Level Translator |
| 0505 XBPX | ![](/images/ics/0505XBPX.JPG) | | Unknown |
| 7418 GA9D12 | ![](/images/ics/7418.JPG) | AON7418 | MOSFET N-CH 30V 46A/50A |
| 1206 89K D8TG | ![](/images/ics/120689K.JPG) | | Unknown |
| LVC8T245 CWZ82422 TXD930B | ![](/images/ics/LVC8T245.JPG) | SN74LVC8T245 | 8-Bit Dual-Supply Bus Transceiver With Configurable Voltage Translation and 3-State Outputs |
| 9MAI7 RW299 PC3X | ![](/images/ics/RW299.JPG) | MT25QU512ABB8E12-0AUT | Serial NOR Flash Embedded Memory 1.8 or 3V |
| TPS2418 66K G4 A10Y | ![](/images/ics/TPS2418.JPG) | TPS2481 | 9-V to 80-V hot swap controller with I2C current monitor and Auto Retry |
| TPS24771 TI 871 AJDX | ![](/images/ics/TPS24771.JPG) | TPS24771 | 2.5-V to 18-V hot swap controller with high performance with analog current monitor |
| TPS40428 TI 7CI C0KI G4 | ![](/images/ics/TPS40428.JPG) | TPS40428 | Dual Output, 2-Phase, Stackable PMBus Synchronous Buck Driverless Controller |
| TPS53515 TI 91I A7IL | ![](/images/ics/TPS53515.JPG) | TPS53515 | 1.5V to 18V (4.5V to 25V Bias) Input, 12A Single Synchronous Step-Down SWIFT Converter |
| UCD90160A | ![](/images/ics/UCD90160A.JPG) | UCD90160A | 16-Rail Power Supply Sequencer and Monitor With ACPI Support |
| CER | ![](/images/ics/SN74LVC1G125.jpeg) | SN74LVC1G125 or compatible | Single bus buffer gate with 3 state output |
| STR | ![](/images/ics/SN74LVC1T45.jpeg) | SN74LVC1T45 or compatible | Single bit dual supply bus transceiver with configurable voltage translation and 3 state outputs, DIR high |
| | | MT40A512M16LY-062E:E | 10GiB DDR4 SDRAM |

## Questions?

Reach out to me if you have any questions regarding this work or if you have some information helpful in reverse engineering of this hardware. 