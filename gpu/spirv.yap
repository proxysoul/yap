-- spirv: a yap program that turns SPIR-V assembly into SPIR-V words for Vulkan, so no shader compiler sits in the build
-- ./spirv gpu/scene.spvasm scene.spv
tape inname 512
tape outname 512
tape src 262144
tape out 131072
tape ops 4096
tape ftext 64
tape fbits 8
tape lc 8
tape fn 8
tape msg 512
row tS 64
row tL 64
row iS 8192
row iL 8192
stash got
stash size
stash p
stash ls
stash le
stash lineno
stash ntok
stash c
stash k
stash n
stash i
stash j
stash t
stash u
stash v
stash w
stash at
stash nid
stash id
stash opnum
stash flag
stash hpos
stash ti
stash first
stash val
stash neg
stash ok
stash xa
stash xb
stash at2
stash id_keep
arg inname 1 got
if got = 0 usage
arg outname 2 got
if got = 0 usage
slurp src inname size
if size = 0xFFFFFFFF noread
plug lc /usr/lib/libSystem.B.dylib
hook fn lc strtof
set at 0
ink ops at OpCapability 17 0\nOpExtInstImport 11 1\nOpMemoryModel 14 0\nOpEntryPoint 15 0\nOpExecutionMode 16 0\nOpDecorate 71 0\nOpMemberDecorate 72 0\n
ink ops at OpTypeVoid 19 1\nOpTypeBool 20 1\nOpTypeInt 21 1\nOpTypeFloat 22 1\nOpTypeVector 23 1\nOpTypeImage 25 1\nOpTypeSampler 26 1\nOpTypeSampledImage 27 1\nOpTypeArray 28 1\nOpTypeStruct 30 1\nOpTypePointer 32 1\nOpTypeFunction 33 1\n
ink ops at OpConstant 43 0\nOpConstantComposite 44 0\nOpFunction 54 0\nOpFunctionParameter 55 0\nOpFunctionEnd 56 0\nOpFunctionCall 57 0\nOpVariable 59 0\nOpLoad 61 0\nOpStore 62 0\nOpAccessChain 65 0\n
ink ops at OpVectorShuffle 79 0\nOpCompositeConstruct 80 0\nOpCompositeExtract 81 0\nOpSampledImage 86 0\nOpImageSampleImplicitLod 87 0\nOpImageSampleDrefExplicitLod 90 0\nOpConvertSToF 111 0\nOpConvertUToF 112 0\n
ink ops at OpFNegate 127 0\nOpIAdd 128 0\nOpFAdd 129 0\nOpISub 130 0\nOpFSub 131 0\nOpFMul 133 0\nOpUDiv 134 0\nOpSDiv 135 0\nOpFDiv 136 0\nOpUMod 137 0\nOpSRem 138 0\nOpVectorTimesScalar 142 0\nOpDot 148 0\n
ink ops at OpAny 154 0\nOpLogicalOr 166 0\nOpSelect 169 0\nOpSLessThan 177 0\nOpFOrdLessThan 184 0\nOpFOrdGreaterThan 186 0\nOpShiftRightLogical 194 0\nOpShiftLeftLogical 196 0\nOpBitwiseAnd 199 0\n
ink ops at OpExtInst 12 0\nOpPhi 245 0\nOpLoopMerge 246 0\nOpLabel 248 1\nOpBranch 249 0\nOpBranchConditional 250 0\nOpReturn 253 0\nOpReturnValue 254 0\n\0
set at 0
pack out at 0x07230203
pack out at 0x00010000
pack out at 0
pack out at 0
pack out at 0
set p 0
vibe next_line
if p >= size finish
add lineno 1
set ls p
vibe find_end
if p >= size line_end
grab c src p
if c = 10 line_end
add p 1
slide find_end
vibe line_end
set le p
add p 1
do split
if ntok = 0 next_line
grab i tS 0
grab c src i
if c = '; next_line
set first 1
set id 0
if ntok < 3 no_result
grab i tS 1
grab c src i
if c != '= no_result
set ti 0
do id_of
set ti 2
do opcode
set first 3
slide emit
vibe no_result
set ti 0
do opcode
vibe emit
set hpos at
pack out at 0
if id = 0 operands
if flag = 0 typed
pack out at id
slide operands
vibe typed
if first >= ntok parts
set ti first
do operand
pack out at id
add first 1
vibe operands
if first >= ntok header
set ti first
do operand
add first 1
slide operands
vibe header
set w at
sub w hpos
shr w 2
shl w 16
or w opnum
set t hpos
pack out t w
slide next_line
vibe finish
set t 12
set w nid
add w 1
pack out t w
dump out at outname ok
if ok = 0 nowrite
set at2 0
ink msg at2 spirv: wrote\s
num msg at2 at
ink msg at2 \sbytes,\s
num msg at2 nid
ink msg at2 \sids\n
spill msg at2
dip 0
-- parts
vibe split
set ntok 0
set i ls
vibe sp_skip
if i >= le sp_end
grab c src i
if c = 32 sp_adv
if c = 9 sp_adv
if c = 13 sp_adv
if ntok >= 64 sp_end
drop tS ntok i
set j i
vibe sp_tok
if j >= le sp_tokend
grab c src j
if c = 32 sp_tokend
if c = 9 sp_tokend
if c = 13 sp_tokend
add j 1
slide sp_tok
vibe sp_tokend
set t j
sub t i
drop tL ntok t
add ntok 1
set i j
slide sp_skip
vibe sp_adv
add i 1
slide sp_skip
vibe sp_end
done
vibe opcode
grab u tS ti
grab v tL ti
set i 0
vibe oc_line
grab c ops i
if c = 0 badop
set j i
vibe oc_name
grab c ops j
if c = 32 oc_named
add j 1
slide oc_name
vibe oc_named
set t j
sub t i
if t != v oc_skip
set n 0
vibe oc_cmp
if n >= v oc_hit
set xa i
add xa n
grab c ops xa
set xb u
add xb n
grab w src xb
if c != w oc_skip
add n 1
slide oc_cmp
vibe oc_hit
add j 1
set opnum 0
vibe oc_num
grab c ops j
if c = 32 oc_flag
sub c '0
mul opnum 10
add opnum c
add j 1
slide oc_num
vibe oc_flag
add j 1
grab c ops j
sub c '0
set flag c
done
vibe oc_skip
grab c ops i
add i 1
if c != 10 oc_skip
slide oc_line
-- an operand: %name is an id, "text" is a string, a number with a dot is a float, any other number is an integer
vibe operand
grab u tS ti
grab v tL ti
grab c src u
if c = '% op_id
if c = 34 op_str
if c = '- op_num
if c < '0 badarg
if c > '9 badarg
vibe op_num
set k 0
vibe op_dot
if k >= v op_int
set t u
add t k
grab c src t
if c = '. op_float
add k 1
slide op_dot
vibe op_float
if v > 60 badarg
set at2 0
copy ftext at2 src u v
push ftext at2 0
ring fn ^fbits.0 ftext 0
unpack w fbits 0
pack out at w
done
vibe op_int
set neg 0
set k 0
grab c src u
if c != '- op_dec
set neg 1
set k 1
vibe op_dec
set val 0
set t u
add t k
grab c src t
if c != '0 op_decloop
set t k
add t 1
if t >= v op_decloop
set t u
add t k
add t 1
grab c src t
if c != 'x op_decloop
add k 2
vibe op_hex
if k >= v op_done
set t u
add t k
grab c src t
shl val 4
if c > '9 op_hexa
sub c '0
add val c
add k 1
slide op_hex
vibe op_hexa
or c 32
sub c 87
add val c
add k 1
slide op_hex
vibe op_decloop
if k >= v op_done
set t u
add t k
grab c src t
if c < '0 badarg
if c > '9 badarg
sub c '0
mul val 10
add val c
add k 1
slide op_decloop
vibe op_done
if neg = 0 op_put
set t 0
sub t val
set val t
vibe op_put
pack out at val
done
vibe op_str
set k 1
vibe op_strloop
if k >= v op_strend
set t u
add t k
grab c src t
if c = 34 op_strend
push out at c
add k 1
slide op_strloop
vibe op_strend
push out at 0
vibe op_pad
set t at
and t 3
if t = 0 op_strdone
push out at 0
slide op_pad
vibe op_strdone
done
vibe op_id
set id_keep id
do id_of
pack out at id
set id id_keep
done
-- ids: every %name gets the next number the first time it shows up, so names can be used before they are defined
vibe id_of
grab u tS ti
grab v tL ti
add u 1
sub v 1
set j 0
vibe io_next
if j >= nid io_new
grab w iL j
if w != v io_skip
grab xa iS j
set xb u
set n 0
vibe io_cmp
if n >= v io_hit
grab c src xa
grab w src xb
if c != w io_skip
add xa 1
add xb 1
add n 1
slide io_cmp
vibe io_hit
set id j
add id 1
done
vibe io_skip
add j 1
slide io_next
vibe io_new
if nid >= 8192 toomany
drop iS nid u
drop iL nid v
add nid 1
set id nid
done
vibe say_line
set at2 0
ink msg at2 spirv: line\s
num msg at2 lineno
ink msg at2 :\s
done
vibe usage
yap usage: ./spirv shaders.spvasm out.spv
dip 1
vibe noread
yap spirv: could not read the assembly
dip 1
vibe nowrite
yap spirv: could not write the module
dip 1
vibe badop
do say_line
ink msg at2 unknown instruction\n
yell msg at2
dip 1
vibe badarg
do say_line
ink msg at2 operand is not an id, a string or a number\n
yell msg at2
dip 1
vibe parts
do say_line
ink msg at2 missing operands\n
yell msg at2
dip 1
vibe toomany
do say_line
ink msg at2 too many ids\n
yell msg at2
dip 1
