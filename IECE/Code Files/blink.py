from machine import Pin
from utime import sleep

heart =  Pin("LED", Pin.OUT)

print("LED starts flashing...")
while True:
    try:
        heart.toggle()
        sleep(.5) 
    except KeyboardInterrupt:
        break
heart.off()
print("Finished.")