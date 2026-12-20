from machine import Pin
from time import sleep
from drive_strength import set_drive_strength

drive = Pin(14, Pin.OUT)


set_drive_strength(14,12)


def light_on():
    drive.value(1)

def light_off():
    drive.value(0)

def set_brightness(level): 
    
    f=1000
    T = 1/f
    To = (level/100) * T
    while True:
        light_on()
        sleep(To)
        light_off()
        sleep(T-To)

set_brightness(100)

   