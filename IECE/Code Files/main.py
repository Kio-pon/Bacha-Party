# ---- 1 IMPORTS ------------------------------------------------------
from machine import Pin, PWM
from time import ticks_ms, ticks_diff
from drive_strength import set_drive_strength

# ---- 2  CONSTANTS ----------------------------------------------------
LED_PIN        = 1   # YOUR LED's GPIO number, from your main.py
BRIGHTER_PIN   = 28     # YOUR brighter button's GPIO number, from your main.py
DIMMER_PIN     = 16     # YOUR dimmer button's GPIO number, from your main.py
LDR_PIN        = 27     # GP27, physical pin 32
DEBOUNCE_MS    = 20      # YOUR Session 10 DEBOUNCE_S, in milliseconds
HEARTBEAT_MS   = 500     # how often the heartbeat flips
PWM_FREQ       = 1000    # YOUR LED's PWM frequency, in Hz
DRIVE_STRENGTH = 12      # YOUR LED's drive strength, in mA
# YOUR other constants from previous sessions go here too

# ---- 3 SETUP: every Pin and PWM created here, once ------------------
# YOUR LED's PWM object, your one set_drive_strength(), and setting frequency call go here
brighter = Pin(BRIGHTER_PIN, Pin.IN, Pin.PULL_UP)
dimmer   = Pin(DIMMER_PIN, Pin.IN, Pin.PULL_UP)
heart = Pin("LED", Pin.OUT)       # the on-board LED
LEVELS = [0,10,20,30,40,50,60,70,80,90,100]

presses = 0
led_on = False
last_beat = ticks_ms()            # when the heartbeat last flipped
edge_seen = False                 # the flag: the handler saw an edge
last_edge = ticks_ms()            # when it saw the most recent one
# stable = button.value()           # the last reading the loop trusted
led = PWM(Pin(1))
led.freq(1000)
# ---- 4 FUNCTIONS: each does one job you can say in a sentence -------
def set_brightness(level):
    duty = (level * 65535) // 100
    led.duty_u16(duty)        # YOUR function from Session 9

def toggle_and_count():
    global presses, led_on
    global index

    new_index = index + level
    if 0 <= new_index < len(LEVELS):
        index = new_index
        new_level = LEVELS[index]
        set_brightness(new_level)
        print("Level:", new_level)        # YOUR toggle and count from Session 10

def beat_if_due():                # flip the heartbeat if it is time
    global last_beat
    if ticks_diff(ticks_ms(), last_beat) >= HEARTBEAT_MS:
        heart.toggle()
        last_beat = ticks_ms()

def on_edge(pin):                 # the handler: note WHEN, nothing else
    global edge_seen, last_edge
    last_edge = ticks_ms()
    edge_seen = True

def pressed():                    # True once per press, after the bounce
    global edge_seen, stable
    if edge_seen and ticks_diff(ticks_ms(), last_edge) >= DEBOUNCE_MS:
        edge_seen = False
        now = button.value()
        if now != stable:
            stable = now
            if now == 0:          # it settled pressed
                return True
    return False

# ---- 5 MAIN LOOP: should read like a description of the behaviour ---
# attach the handler once, here: on_edge must already be defined above.
# Both edges, so the handler hears the bounce on press AND on release
button.irq(trigger=Pin.IRQ_FALLING | Pin.IRQ_RISING, handler=on_edge)
while True:
    beat_if_due()
    if pressed():
        toggle_and_count()