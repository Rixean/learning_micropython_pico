##############################################################################################
# name       : LCD Display
# version    : 1001
# description: - control freenove lcd 1602 display using micropython
#              - using freenove display instead of lcd communicating with pico using i2c
##############################################################################################

import machine
import utime
from I2C_LCD import I2CLcd # freenove libs are in project root folder

# custom libraries need to be uploaded to pico file system root or in lib folder
# mpremote fs mkdir :lib
# mpremote fs cp I2C_LCD.py LCD_API.py :/lib

# initialize I2C
my_i2c_0 = machine.I2C(
        0,                  # using I2C0 on pico
        sda=machine.Pin(0), # GP0 as data pin
        scl=machine.Pin(1), # GP1 as clock pin
        freq=400000         # 400 megahertz frequency
        )

# detect I2C LCD Display address (usually 0x27 or 0x3F)
my_devices = my_i2c_0.scan()
if not my_devices:
    raise RuntimeError("No I2C devices found. Check your SDA/SCL wiring.")

# initialize freenove LCD object (2 rows, 16 columns)
my_lcd = I2CLcd(
        my_i2c_0,      # initialized machine.i2c object
        my_devices[0], # i2c object address
        2,             # lcd screen has 2 rows
        16             # lcd screen has 16 columns
        )

# freenove equivalent to getting started book
my_lcd.clear()                  # replaces sending the 0x01 clear command
my_lcd.move_to(2,0)             # column 0, row 0 (top line)
my_lcd.putstr("Hallo TIAGO.")   # replace looping through characters with write to()
my_lcd.move_to(1,1)             # column 0, row 0 (top line)
my_lcd.putstr("Gelber Gurtel.") # replace looping through characters with write to()

