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
led_on = False

def on_press(pin): # runs the moment the pin falls
    global presses, led_on # explained after this task
    led_on = not led_on
    if led_on:
        set_brightness(100)
    else:
        set_brightness(0)
    presses = presses + 1
    print("Presses:",presses)
    
    # -> LOOP: attach the handler once, just above while T  rue:
button.irq(trigger=Pin.IRQ_FALLING, handler=on_press)
while True: # the loop now only beats
    heart.toggle()
    sleep(0.5)