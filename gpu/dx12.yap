-- DirectX 12 on Windows: the scanned-rock scene offscreen at 1920x1080 with 4x MSAA and sun shadows, timed, then read back to dx12.bmp
use d3d.yap
do dx12_setup
do dx12_bench
dip 0
