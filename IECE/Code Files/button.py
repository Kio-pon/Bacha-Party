from machine import Pin,PWM
from time import sleep
from drive_strength import set_drive_strength

constant = 28
button = Pin(constant, Pin.IN, Pin.PULL_UP)

# last = button.value()
# count = 0

    
while True:
#     now = button.value()
#     if last == 1 and now == 0:
#         last = now
        # print("Pressed")
        # count+=1
        # print(count)
    print(button.value())
    sleep(0.1)








