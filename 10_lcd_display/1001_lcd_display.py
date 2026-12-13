##############################################################################################
# name       : LCD Display
# version    : 1001
# description: - control freenove lcd 1602 display using micropython
#              - using freenove display instead of lcd communicating with pico using i2c
##############################################################################################

import machine
import utime
from I2C_LCD import I2CLcd


