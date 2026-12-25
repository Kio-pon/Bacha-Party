from machine import Pin
from time import sleep

LED_PIN = 16
SHORT = 0.1
LONG = 0.6

drive = Pin(LED_PIN, Pin.OUT)



def light_on():
    drive.value(1)

def light_off():
    drive.value(0)

def flash(seconds):
    light_on()
    sleep(seconds)
    light_off()
    sleep(seconds)

while True:
    flash(SHORT)
    flash(SHORT)
    flash(LONG)