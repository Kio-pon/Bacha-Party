from machine import ADC, Pin, PWM, Timer
from time import ticks_ms, ticks_diff,sleep
from drive_strength import set_drive_strength


# ---- CONSTANTS -------------------------------------------------------

LED_PIN        = 1
BRIGHTER_PIN    = 28
DIMMER_PIN      = 16
DEBOUNCE_MS    = 50
HEARTBEAT_MS   = 500
PWM_FREQ       = 1000
DRIVE_STRENGTH = 12
POT_PIN = 26 

# ---- SETUP -----------------------------------------------------------

button1 = Pin(BRIGHTER_PIN, Pin.IN, Pin.PULL_UP)
button2 = Pin(DIMMER_PIN, Pin.IN, Pin.PULL_UP)
heart = Pin("LED", Pin.OUT)
drive = Pin(LED_PIN, Pin.OUT)

pot = ADC(Pin(POT_PIN))
FULL_SCALE = 65535
V_REF = 3.3

set_drive_strength(LED_PIN, DRIVE_STRENGTH)

pwm = PWM(drive)
pwm.freq(PWM_FREQ)
pwm.duty_u16(1)
LEVELS = [0,10,20,30,40,50,60,70,80,90,100]
# print(LEVELS)

# ---- STATE -----------------------------------------------------------

presses = 0
led_on = False
last_beat = ticks_ms()
edge_seen = False
last_edge = ticks_ms()
stable = button1.value()
index = 0


# ---- FUNCTIONS -------------------------------------------------------


def set_brightness(level):
    duty = (level * 65535) // 100
    pwm.duty_u16(duty)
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


def brighter_pressed():
    global edge_seen, stable
    if not edge_seen:
        return False

    now = ticks_ms()

    if ticks_diff(now, last_edge) < DEBOUNCE_MS:
        return False

    edge_seen = False

    current = button1.value()

    if current != stable:
        stable = current

        if current == 0:
            return True

    return False

def dimmer_pressed():
    global edge_seen, stable
    if not edge_seen:
        return False

    now = ticks_ms()

    if ticks_diff(now, last_edge) < DEBOUNCE_MS:
        return False

    edge_seen = False

    current = button2.value()

    if current != stable:
        stable = current

        if current == 0:
            return True

    return False

def step(level):
    global index

    new_index = index + level
    if 0 <= new_index < len(LEVELS):
        index = new_index
        new_level = LEVELS[index]
        set_brightness(new_level)
        print("Level:", new_level)

def knob_percent(counts):
    percentage = (counts/65535)*100
    return int(percentage)

def beat(t):
    heart.toggle()


# ---- BUTTON INTERRUPT -----------------------------------------------

button1.irq(trigger=Pin.IRQ_FALLING | Pin.IRQ_RISING,handler=on_edge)
button2.irq(trigger=Pin.IRQ_FALLING | Pin.IRQ_RISING,handler=on_edge)
heartbeat = Timer(period=HEARTBEAT_MS, mode=Timer.PERIODIC, callback=beat)

# ---- MAIN LOOP -------------------------------------------------------

while True:

    # Heartbeat LED
    # beat_if_due()
    counts = pot.read_u16()
    set_brightness(knob_percent(counts))

    # if brighter_pressed():
    #     step(1)
    # if dimmer_pressed():
    #     step(-1)

    # print(button2.value())
    # sleep(0.2)
