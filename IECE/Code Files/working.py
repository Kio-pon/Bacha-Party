from machine import Pin
from time import sleep

drive = Pin(28, Pin.OUT)

drive.value(1)
print("LED starts flashing...")
sleep(10)



# def light_on():
#     drive.value(1)

# def light_off():
#     drive.value(0)


# print(type(drive))

# light_on()
# sleep(1)
# light_off()
# print(drive)
# while drive!=0:
#     # light_on()
#     # sleep(1)
#     # light_off()
#     # sleep(1)
#     # light_on()
#     light_on()
#     sleep(SHORT)
#     # light_off()
#     sleep(SHORT)
#     light_on()
#     sleep(LONG)
#     light_off()
#     sleep(SHORT)
#     light_on()
#     sleep(SHORT)
#     light_off()    
