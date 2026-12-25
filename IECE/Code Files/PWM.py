from machine import Pin,PWM
from time import sleep
from drive_strength import set_drive_strength


led = PWM(Pin(1))
led.freq(1000)
# led.duty_u16(32768)


# drive = Pin(28, Pin.OUT)


# set_drive_strength(28,12)



def set_brightness(level): 
    duty = int((level/100)*32768)
    led.duty_u16(duty)
    
while True:
    for i in range(0,101,10):
        set_brightness(i)
        sleep(0.1)
    for j in range(100,-1,-10):
        set_brightness(j)
        sleep(0.1)
    

