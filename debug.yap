stash debugBuild
stash debugFixes
stash imageOffset
stash instructionIx
stash labelFile
vibe native_options
if got != 4 try_debug
grab c outpath 2
if c != 'p usage
grab c outpath 3
if c != 'c usage
arg src 3 dl
if dl = 0 usage
set ds 0
grab c src 0
if c != '0 pc_decimal
grab c src 1
if c != 'x pc_decimal
set ds 2
sub dl 2
do hexnum
slide pc_validate
vibe pc_decimal
do decnum
vibe pc_validate
if dok = 0 usage
if dv < 1024 bad_pc
and t dv 3
if t != 0 bad_pc
set imageOffset dv
sub instructionIx dv 1024
shr instructionIx 2
set queryMode 8
done
vibe try_debug
if got != 7 usage
grab c outpath 2
if c != 'd usage
grab c outpath 3
if c != 'e usage
grab c outpath 4
if c != 'b usage
grab c outpath 5
if c != 'u usage
grab c outpath 6
if c != 'g usage
arg outpath 3 got
if got = 0 usage
set debugBuild 1
done
vibe debug_stubs
if debugBuild = 0 debug_end
set debugFixes nf
set i 0
vibe debug_next
if i >= debugFixes debug_end
grab fk fixK i
if fk != 4 debug_skip
drop fixA i pc
grab lineno fixN i
grab fp fixP i
mul imageOffset fp 4
add imageOffset 1024
set resultAt 0
do print_location
ink listing resultAt pc=
num listing resultAt imageOffset
push listing resultAt 10
set fa lp
copy lit lp listing 0 resultAt
set ar 1
do e_adr
set nr 2
set nv resultAt
do e_num
push code pc 0xD2800040
set sn 4
do e_sys
sub ins trappos pc
and ins 0x3FFFFFF
or ins 0x14000000
push code pc ins
vibe debug_skip
add i 1
slide debug_next
vibe debug_end
done
vibe pc_check_image
arg outpath 4 got
if got = 0 project_map
slurp importData outpath got
if got != op stale_image
set i 0
vibe pc_compare
if i >= got project_map
grab t importData i
grab u out i
if t != u stale_image
add i 1
slide pc_compare
vibe stale_image
yap binary does not match this source and writer
dip 1
vibe pc_line
grab t lineCode lineno
if instructionIx < t bad_pc
add u lineno 1
grab u lineCode u
if instructionIx >= u map_next
do print_location
if labelFile != fileId pc_entry
if labelL = 0 pc_entry
ink listing resultAt vibe\s
copy listing resultAt src labelS labelL
slide pc_location
vibe pc_entry
ink listing resultAt entry
vibe pc_location
ink listing resultAt \spc=
num listing resultAt imageOffset
ink listing resultAt \s+
grab t lineCode lineno
sub t instructionIx t
mul t 4
num listing resultAt t
ink listing resultAt B\s
slide map_size
vibe bad_pc
yap expected an aligned ARM64 image offset inside a source instruction
dip 1
