stash relief
stash trail
stash edgeX
stash rise
stash pathX
stash pathZ
vibe ground
sub trail pathZ 8000
mul edgeX trail trail
shr edgeX 15
sub edgeX 1200 edgeX
mul edgeX trail
sdiv edgeX 3000
sub edgeX pathX edgeX
sub edgeX 8000
abs edgeX
set rise 0
if pathZ < 5400 banks
sub rise pathZ 5400
mul rise 18
div rise 100
vibe banks
set relief rise
if edgeX < 1750 contour_done
sub edgeX 1750
mul edgeX 73
div edgeX 1000
add relief edgeX
vibe contour_done
done
