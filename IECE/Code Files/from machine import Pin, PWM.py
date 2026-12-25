from machine import Pin, PWM
from time import sleep

led = PWM(Pin(1))
led.freq(1000)

button = Pin(28, Pin.IN, Pin.PULL_UP)
heart = Pin("LED", Pin.OUT)

presses = 0
led_on = False


def set_brightness(level):
    duty = int((level / 100) * 65535)
    led.duty_u16(duty)


def on_press():
    global presses, led_on

    presses += 1
    led_on = not led_on

    if led_on:
        set_brightness(100)
    else:
        set_brightness(0)

    print("Presses:", presses)


button.irq(trigger=Pin.IRQ_FALLING, handler=on_press())

set_brightness(0)

while True:
    heart.toggle()
    sleep(0.5)
