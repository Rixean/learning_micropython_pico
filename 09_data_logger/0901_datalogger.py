##############################################################################################
# name       : Datalogger
# version    : 0901
# description: - writing logfile to pico persistent memory
##############################################################################################

# File System -> where pico stores all the programs you've been writing (non-volatile storage)

import machine
import utime

# get internal temperature sensore voltage value
sensor_temperature = machine.ADC(machine.ADC.CORE_TEMP)

# convert voltage value to bytes
conversion_factor = 3.3/(65535)
reading = sensor_temperature.read_u16() * conversion_factor

# convert bytes to temperature in degrees celsius
temperature = 27 - (reading - 0.706)/0.001721

# open file - write temperature - close file so it's saved to persistent memory
file = open("temperature.txt", "w")
file.write(str(temperature))
file.close()

# file can be read in repl by opening it and reading its contents:
# file = open("temperature.txt", "r")
# file.read()
