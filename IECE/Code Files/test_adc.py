from machine import ADC, Pin
from time import sleep
#  CONSTANTS
# POT_PIN = 26 # GP26, physical pin 31
# pot = ADC(Pin(POT_PIN))
LDR_PIN = 27
ldr = ADC(Pin(LDR_PIN))
DARK = 23461
BRIGHT = 64671


# -¿ CONSTANTS
FULL_SCALE = 65535 # the count for the reference voltage
V_REF = 3.3 # the reference voltage, in volts
# -¿ FUNCTIONS
def counts_to_volts(counts):
    return counts * V_REF / FULL_SCALE
# -¿ LOOP: print both

def light_percent(counts):
    scale = ((counts-DARK)/BRIGHT-DARK)*100
    if scale <=0:
        return 0
    elif scale>0:
        return 100




while True:
    # counts = pot.read_u16()
    # print(counts, counts_to_volts(counts))
    # # print(pot.read_u16())
    counts = ldr.read_u16()
    print(light_percent(counts))
    sleep(0.2)
    