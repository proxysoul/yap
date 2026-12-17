row prior 92
stash prevAnim
stash fade
stash duration
stash weight
stash invWeight
stash oldX
stash oldY
stash oldZ
stash prevX
stash prevY
stash prevZ
stash rotIndex
stash dp
stash norm
stash fromqx
stash fromqy
stash fromqz
stash fromqw
vibe pose_transition
if stepNo = 0 pose_now
if prevAnim = animation pose_now
set duration 8
pick duration 12 animation >= 3
set fade duration
set oldX prevX
set oldY prevY
set oldZ prevZ
set part 10
vibe read_pose
attitude part qx qy qz qw
mul rotIndex part 4
drop prior rotIndex qx
add rotIndex 1
drop prior rotIndex qy
add rotIndex 1
drop prior rotIndex qz
add rotIndex 1
drop prior rotIndex qw
add rotIndex 1
add part 1
if part < 23 read_pose
vibe pose_now
set prevAnim animation
set weight 1000
if fade = 0 target_pose
sub weight duration fade
add weight 1
mul weight 1000
div weight duration
mul tmp weight 2
sub tmp 3000 tmp
mul weight weight
mul weight tmp
div weight 1000000
vibe target_pose
do animated
if fade = 0 blend_done
sub fade 1
set part 10
vibe interpolate
attitude part qx qy qz qw
mul rotIndex part 4
set dp 0
grab fromqx prior rotIndex
add rotIndex 1
mul tmp fromqx qx
add dp tmp
grab fromqy prior rotIndex
add rotIndex 1
mul tmp fromqy qy
add dp tmp
grab fromqz prior rotIndex
add rotIndex 1
mul tmp fromqz qz
add dp tmp
grab fromqw prior rotIndex
add rotIndex 1
mul tmp fromqw qw
add dp tmp
sub invWeight 1000 weight
if dp < 0x80000000 same_side
sub invWeight 0 invWeight
vibe same_side
set norm 0
mul qx weight
mul tmp fromqx invWeight
add qx tmp
sdiv qx 1000
mul tmp qx qx
add norm tmp
mul qy weight
mul tmp fromqy invWeight
add qy tmp
sdiv qy 1000
mul tmp qy qy
add norm tmp
mul qz weight
mul tmp fromqz invWeight
add qz tmp
sdiv qz 1000
mul tmp qz qz
add norm tmp
mul qw weight
mul tmp fromqw invWeight
add qw tmp
sdiv qw 1000
mul tmp qw qw
add norm tmp
root norm norm
if norm = 0 skip_joint
mul qx 1000
sdiv qx norm
mul qy 1000
sdiv qy norm
mul qz 1000
sdiv qz norm
mul qw 1000
sdiv qw norm
orient part qx qy qz qw
vibe skip_joint
add part 1
if part < 23 interpolate
vibe blend_done
done
vibe blend_root
sub tmp xx oldX
mul tmp weight
sdiv tmp 1000
add xx oldX tmp
set prevX xx
sub tmp yy oldY
mul tmp weight
sdiv tmp 1000
add yy oldY tmp
set prevY yy
sub tmp zz oldZ
mul tmp weight
sdiv tmp 1000
add zz oldZ tmp
set prevZ zz
done
