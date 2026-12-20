from machine import Pin, PWM
from time import ticks_ms, ticks_diff
from drive_strength import set_drive_strength


# ---- CONSTANTS -------------------------------------------------------

LED_PIN        = 1
BRIGHTER_PIN     = 28
DEBOUNCE_MS    = 50
HEARTBEAT_MS   = 500
PWM_FREQ       = 1000
DRIVE_STRENGTH = 12


# ---- SETUP -----------------------------------------------------------

button = Pin(BRIGHTER_PIN, Pin.IN, Pin.PULL_UP)

heart = Pin("LED", Pin.OUT)

drive = Pin(LED_PIN, Pin.OUT)

set_drive_strength(LED_PIN, DRIVE_STRENGTH)

pwm = PWM(drive)
pwm.freq(PWM_FREQ)
pwm.duty_u16(1)
LEVELS = list(range(0,110,10))
# print(LEVELS)

# ---- STATE -----------------------------------------------------------

presses = 0
led_on = False

last_beat = ticks_ms()

edge_seen = False
last_edge = ticks_ms()
stable = button.value()


# ---- FUNCTIONS -------------------------------------------------------


def set_brightness(level):
    duty = (level * 65535) // 100
    pwm.duty_u16(duty)


def toggle_and_count():
    global presses, led_on

    led_on = not led_on

    if led_on:
        set_brightness(100)
    else:
        set_brightness(0)

    presses += 1

    print("Presses:", presses)
    # print("LED:", "ON" if led_on else "OFF")


def beat_if_due():
    global last_beat

    now = ticks_ms()

    if ticks_diff(now, last_beat) >= HEARTBEAT_MS:
        heart.toggle()
        last_beat = now


def on_edge(pin):
    global edge_seen, last_edge

    last_edge = ticks_ms()
    edge_seen = True


def pressed():
    global edge_seen, stable

    if not edge_seen:
        return False

    now = ticks_ms()

    if ticks_diff(now, last_edge) < DEBOUNCE_MS:
        return False

    edge_seen = False

    current = button.value()

    if current != stable:
        stable = current

        if current == 0:
            return True

    return False


# ---- BUTTON INTERRUPT -----------------------------------------------

button.irq(trigger=Pin.IRQ_FALLING | Pin.IRQ_RISING,handler=on_edge)


# ---- MAIN LOOP -------------------------------------------------------

while True:

    # Heartbeat LED
    beat_if_due()

    # Button
    if pressed():
        toggle_and_count()
