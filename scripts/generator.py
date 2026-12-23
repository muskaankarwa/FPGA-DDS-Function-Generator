import math
with open('sine.mem', 'w') as f:
    for i in range(1024):
        f.write('%03X\n' % round(2047.5 + 2047.5 * math.sin(2 * math.pi * i / 1024)))
