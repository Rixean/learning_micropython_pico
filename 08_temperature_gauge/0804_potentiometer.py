##############################################################################################
# name       : Temperature
# version    : 0803
# description: - reading pico internal temperature
#               - drive led brightness using potentiometer
##############################################################################################

import machine
import utime

# rotary potentiometer, wire in middle surrounded by resistor connected to 2 wires
# configure pin GP26 as 1st channel
potentiometer = machine.ADC(26)
# sensor_temp = machine.ADC(4)
# voltage divider: 1 resistor pin to 3.3V and other to GND to get voltage range 0 - 3.3

# create LED object on GP15 and activate PWM output in the pin
# Channel B[7] 2nd output of eighth slice counting from 0 (what does this mean? what are slices?)
led = machine.PWM(machine.Pin(15))
# set frequency to 1000 Hz, 1000 cycles per second (sets pulse width?)
led.freq(1000)

conversion_factor = 3.3 / (65535)
# voltage = 0.0
reading = 0.0
temperature = 0.0

while True:
    # voltage = potentiometer.read_u16() * conversion_factor
    # reading = sensor_temp.read_u16() * conversion_factor
    # print(potentiometer.read_u16())
    # temperature = 27 - (reading - 0.706)/0.001721
    # print(voltage)
    # print(temperature)
    # utime.sleep(2)

    # take raw reading from analog input connected to potentiometer and use duty-cycle
    # duty-cycle: control pins output 0(off) 100%(on) for all 1000 pulses per second
    #   * low duty cycle acts like low voltage (LED dims)
    #   * high duty cycle actls like high voltage (LED brighter)
    #       --> frequency change interpreted by brain as brightnes change
    # use duty_u16 in combination with read_u16 to interpret signal as 16 bit value
    led.duty_u16(potentiometer.read_u16())

# ADC -> Analog to Digital Converter: converts analog signal to digital
#       -> Resolution: measured in bits 
#           pico = 12 bits, value range 0 - 4095
#           micropython transforms range to 0 - 65,535 (16 bit) (convention)
#       -> Channels: total analog signals for conversion
#           GP26 = GP26_ADC0 = channel 0
#           GP27 = GP27_ADC1 = channel 1
#           GP28 = GP28_ADC2 = channel 2
#           4th channel connected to internal temperature sensor

# DAC -> Digital to Analog Converter: simulates analog output from digital signal using PWM
#       -> Pulse Width Modulation (PWM)
#           -> Pulse: process of toggling digital output on and off
#           -> Modulate: alerting how quickly signal toggles to communicate width of Pulse
