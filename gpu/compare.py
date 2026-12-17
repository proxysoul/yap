from PIL import Image
import numpy as np
a=np.asarray(Image.open('proof/gpu/dx12.png').convert('RGB')).astype(int)
b=np.asarray(Image.open('proof/gpu/vulkan.png').convert('RGB')).astype(int)
for name,(y0,y1,x0,x1) in {'sky top':(0,40,0,1920),'sky mid':(300,340,0,1920),'horizon':(500,520,1500,1900),'ground near':(1000,1080,0,1920),'boulder':(560,640,470,700)}.items():
    print(name,a[y0:y1,x0:x1].mean((0,1)).round(1),b[y0:y1,x0:x1].mean((0,1)).round(1))
d=np.abs(a-b).sum(2)
print('mean abs diff',d.mean().round(2),'pixels >30',(d>30).mean().round(4))
