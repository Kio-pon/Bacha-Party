

# bus_test.py -- quick tests for today, not part of main.py
# -> IMPORTS
from bmp280 import BMP280
from machine import Pin, I2C
from time import sleep

# -> CONSTANTS
SDA_PIN = 4 # GP4, physical pin 6
SCL_PIN = 5 # GP5, physical pin 7
I2C_FREQ = 100000 # 100 kHz
# -> SETUP
i2c = I2C(0, sda=Pin(SDA_PIN), scl=Pin(SCL_PIN), freq=I2C_FREQ)
# -> LOOP (runs once)



# -> CONSTANTS
BMP_ADDR = 0x76 # YOUR address, from Task 13.4
REG_ID = 0xD0 # the chip ID register
REG_RESET = 0xE0
REG_CTRL_MEAS = 0xF4
REG_TEMP = 0xFA # three bytes: 0xFA, 0xFB, 0xFC
REG_CALIB = 0x88 # the first two of the chip's calibration bytes

# -> LOOP (runs once)
data = i2c.readfrom_mem(BMP_ADDR, REG_ID, 1) # device, register, 1 byte
i2c.writeto_mem(BMP_ADDR, REG_RESET, bytes([0xB6])) # reset the chip

sleep(0.01) # it restarts in 2 ms
sensor = BMP280(i2c, BMP_ADDR)
print(list(i2c.readfrom_mem(BMP_ADDR, REG_CALIB, 2)))



# -> IMPORTS: add
# -> CONSTANTS: add

# -> SETUP: add, below the i2c line
# -> LOOP: replace the earlier lines
while True:
    # print(list(i2c.readfrom_mem(BMP_ADDR, REG_TEMP, 3)))
    # i2c.writeto_mem(BMP_ADDR, REG_CTRL_MEAS, bytes([0x27])) # reset the chip
    print(sensor.temperature, sensor.pressure / 100) # deg C, hPa
    sleep(1)
    # sleep(1)



# -> IMPORTS: add
# -> CONSTANTS: add
# -> SETUP: delete the reset, sleep and 0x27 lines, and add

# -> LOOP: replace the earlier lines
