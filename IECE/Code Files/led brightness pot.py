from machine import Pin,PWM
led = PWM(Pin(0))
led.freq(1000) 
# from time import sleep
# from drive_strength import set_drive_strength

constant = 28
button = Pin(constant, Pin.IN, Pin.PULL_UP)

def set_brightness(level): 
    duty = int((level/100)*65535)
    led.duty_u16(duty)

presses = 0
last = button.value()
brightness = 0
set_brightness(0)
while True:
    now = button.value()
    if last == 1 and now == 0:
        presses+=1
        if brightness == 0:
            brightness = 100
        else:
            brightness = 0

set_brightness(brightness)
print("Presses",presses)
last = now

# while True:
#     print(button.value())
#     sleep(0.1)








