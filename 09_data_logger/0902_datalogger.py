##############################################################################################
# name       : Datalogger
# version    : 0901
# description: - writing logfile to pico persistent memory
#              - add logic to keep writing internal temperature to log
#              - add function to rotate log every 1 minute
##############################################################################################

# File System -> where pico stores all the programs you've been writing (non-volatile storage)

import machine
import utime

# get internal temperature sensore voltage value
sensor_temperature = machine.ADC(machine.ADC.CORE_TEMP)

# convert voltage value to bytes
conversion_factor = 3.3/(65535)

# variable to count if loop has run for +/- 60 seconds
minute_counter = 0
log_nr = 0

# open initial log file
log_file = open(("temperature_" + str(log_nr) + ".txt"), "w")

# Enter main program loop
while True:
    # read current voltage of internal temperature sensor
    reading = sensor_temperature.read_u16() * conversion_factor

    # convert bytes to temperature in degrees celsius
    temperature = 27 - (reading - 0.706)/0.001721

    log_file.write(str(temperature) + '\n') # write temperature value to buffer
    log_file.flush() # save buffer content to persitent memory

    utime.sleep(1) # pause execution for 1 second
    minute_counter = minute_counter + 1 # increase minute counter

    if minute_counter == 60:
        log_file.close() # close current log file
        log_nr = (log_nr + 1) % 2 # switch log file number
        log_file = open(("temperature_" + str(log_nr) + ".txt"), "w") # open new log file
        minute_counter = 0 # reset counter after 1 minute

# file can be read in repl by opening it and reading its contents:
# file = open("temperature.txt", "r")
# file.read()

# pi pico has 128kB persistent memory, that's why I focussed on rotating log and limiting
# the logs that I can see. For reference 'hello world' = 11 bytes (11 characters)

# after deploying thist script to the pico and resetting using leader mp, using mpremote repl
# command starts an interactive terminal but I can not input anything. How is this possible?
# Is it because of the while True loop? if so, How can an infinite loop be repled?
