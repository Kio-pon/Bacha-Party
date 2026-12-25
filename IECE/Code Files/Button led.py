from machine import Pin, PWM
from time import sleep_ms

led = PWM(Pin(1))
led.freq(1000)

constant = 28

button = Pin(constant, Pin.IN, Pin.PULL_UP)

def set_brightness(level):
    duty = int((level / 100) * 65535)
    led.duty_u16(duty)
debounce_s = 0.02
presses = 0
last = button.value()
brightness = 0

# set_brightness(brightness)

while True:
    now = button.value()

    
    if last == 1 and now == 0:
        presses += 1

        
        if brightness == 0:
            brightness = 100
        else:
            brightness = 0

        set_brightness(brightness)
        print("Presses:", presses)

    last = now
