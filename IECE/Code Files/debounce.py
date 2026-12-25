from machine import Pin, PWM
from time import sleep

led = PWM(Pin(1)) 
led.freq(1000)

constant = 28

button = Pin(constant, Pin.IN, Pin.PULL_UP)
heart =  Pin("LED", Pin.OUT)

def set_brightness(level):
    duty = int((level / 100) * 65535)
    led.duty_u16(duty)
debounce_s = 0.05
presses = 0
last = button.value()
brightness = 0

# set_brightness(brightness)

while True:
    now = button.value()
    # now = 1
    
    if now!=last:
    # if last == 1 and now == 0:
        if now==0:
            presses += 1
            if brightness == 0:
                brightness = 100
                print("Presses:", presses)
            else:
                brightness = 0
                print("Presses:", presses)

        set_brightness(brightness)
        sleep(debounce_s)
        
        # heart.off()
    last = now
    heart.toggle()
    sleep(.5) 
