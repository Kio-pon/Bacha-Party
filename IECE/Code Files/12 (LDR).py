# ---- 1 IMPORTS ------------------------------------------------------
from machine import ADC, Pin, PWM, Timer
from time import ticks_ms, ticks_diff
from drive_strength import set_drive_strength
# ---- 2 CONSTANTS ----------------------------------------------------

LED_PIN        = 1
HEARTBEAT_MS   = 500
PWM_FREQ       = 1000
LDR_PIN = 27
DARK = 23461
BRIGHT = 64671
FULL_SCALE = 65535
SAMPLE_MS = 100
# ---- 3 SETUP --------------------------------------------------------

ldr = ADC(Pin(LDR_PIN))
heart = Pin("LED", Pin.OUT)
ldr = ADC(Pin(LDR_PIN))
latest = 0 # the most recent LDR reading
fresh = False # the flag: a new reading is waiting
led = PWM(Pin(LED_PIN))
led.freq(PWM_FREQ)



# YOUR PWM object, set˙drive˙strength() and buttons, as Session 11 left them
# ---- 4 FUNCTIONS ----------------------------------------------------
# set˙brightness(), knob˙percent(), light˙percent() and your
# button functions: YOURS, as written today
def beat(t): # timer callback: flip and leave
    heart.toggle()
def sample(t): # timer callback: note the reading, nothing else
    global latest, fresh
    latest = ldr.read_u16()
    fresh = True



def light_percent(counts):
    scale = (counts-DARK)/(BRIGHT-DARK)*100
    if scale <0:
        scale= 0
    if scale>100:
        scale= 100
    
    return scale

def set_brightness(level):
    duty = int((level / 100 *FULL_SCALE))
    led.duty_u16(duty)


# ---- 5 MAIN LOOP ----------------------------------------------------
# YOUR irq() lines from Session 11 stay here; the timers start beside them
heartbeat = Timer(period=HEARTBEAT_MS, mode=Timer.PERIODIC, callback=beat) #type:ignore
sampler = Timer(period=SAMPLE_MS, mode=Timer.PERIODIC, callback=sample) # type:ignore

while True:
    if fresh:
        fresh = False
        set_brightness(100 - light_percent(latest)) # YOUR choice: which way should it respond?
        print(latest)