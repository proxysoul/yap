import math,random,wave,array
rng=random.Random(44)
samples=array.array('h')
breeze=0
for i in range(22050*18):
    t=i/22050
    breeze=0.965*breeze+rng.uniform(-1,1)*190
    u=t%4.5
    bird=math.sin(6.283*(1900*u+420*u*u+8*math.sin(21*u)))*max(0,math.sin(29*u))**4 if u<.73 else 0
    insects=math.sin(27700*t+4*math.cos(61*t))*max(0,math.cos(27*t))**2
    samples.append(int((breeze+insects*150+bird*1150+rng.uniform(-120,120))*min(t,18-t,1)))
with wave.open('assets/canopy.wav','wb') as out:
    out.setparams((1,2,22050,0,'NONE',''))
    out.writeframes(samples.tobytes())
