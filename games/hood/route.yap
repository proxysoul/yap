vibe automate
if replay = 'm force_take
if replay = 'v force_take
slide action_route
vibe force_take
if takeHasRig = 0 bad_asset
if motion = 1 auto_end
do start_take
done
vibe action_route
set deltaX 0
set deltaY 0
set keyState 0
set modeState 0
if replay = 'k rig_climb
if replay = 'p demo_run
if replay = 't time_run
if replay = 's auto_end
if stepNo = 5 front
if stepNo = 55 front
if stepNo < 60 auto_end
if stepNo < 92 walk_west
if stepNo = 92 leap
if stepNo < 138 auto_end
if stepNo < 158 crouching
if stepNo = 158 reboot
if stepNo < 279 rock_route
if stepNo = 279 reboot
if stepNo < 533 trail_run
if stepNo = 533 reboot
if stepNo < 615 walk_east
if stepNo < 644 aiming_test
if stepNo < 647 firing_test
slide auto_end
vibe demo_run
if stepNo != 20 auto_end
set keyState 255
done
vibe time_run
mod tmp stepNo 180
set keyState 1
pick keyState 2 tmp >= 90
done
vibe front
set keyState 128
done
vibe walk_west
set keyState 4
done
vibe leap
set keyState 16
done
vibe crouching
set modeState 8
done
vibe reboot
set keyState 64
done
vibe rig_climb
if stepNo >= 150 auto_end
vibe rock_route
set keyState 36
done
vibe trail_run
set keyState 1
done
vibe walk_east
set keyState 8
done
vibe aiming_test
set modeState 2
done
vibe firing_test
set modeState 6
vibe auto_end
done
vibe snapshots
if replay = 'm snap_take
if replay = 'v log_pose
if replay = 'k rig_log
if replay = 'p snap_pose
if replay = 't snap_time
if replay = 's snap_start
if stepNo >= 660 leave
if stepNo = 50 snap_save
if stepNo = 84 snap_save
if stepNo = 108 snap_save
if stepNo = 149 snap_save
if stepNo = 275 snap_save
if stepNo = 325 snap_save
if stepNo = 342 snap_save
if stepNo = 360 snap_save
if stepNo = 382 snap_save
if stepNo = 451 snap_save
if stepNo = 497 snap_save
if stepNo = 529 snap_save
if stepNo = 547 snap_save
if stepNo = 637 snap_save
if stepNo = 645 snap_save
done
vibe snap_pose
if stepNo > 232 leave
if stepNo < 21 auto_end
sub tmp stepNo 21
mod tmp 5
if tmp != 0 auto_end
slide snap_save
vibe snap_start
if stepNo = 60 snap_save
if stepNo >= 62 leave
done
vibe snap_time
if elapsed < 6000 auto_end
set pos 0
ink text pos FPS\s
num text pos fps
ink text pos \nticks\s
num text pos stepNo
ink text pos \nframes\s
num text pos rendered
ink text pos \n
spill text pos
slide leave
vibe snap_save
set pos 0
ink path pos .play/frame
num path pos stepNo
ink path pos .tiff\0
capture path
done
tape points 1400
stash point
vibe rig_log
if stepNo >= 151 leave
set pos 0
pack points pos stepNo
pack points pos phase
pack points pos py
pack points pos pz
set point 10
vibe rig_joint
world point xx yy zz
pack points pos xx
pack points pos yy
pack points pos zz
add point 1
if point < 23 rig_joint
if point = 51 rig_finger
if point = 54 rig_right
if point = 62 rig_knuckle
if point = 65 rig_export
set point 50
slide rig_joint
vibe rig_finger
set point 53
slide rig_joint
vibe rig_right
set point 61
slide rig_joint
vibe rig_knuckle
set point 64
slide rig_joint
vibe rig_export
spill points pos
done
vibe snap_take
if stepNo > 491 leave
if stepNo = 5 snap_save
if stepNo = 38 snap_save
if stepNo = 102 snap_save
if stepNo = 183 snap_save
if stepNo = 266 snap_save
if stepNo = 349 snap_save
if stepNo = 420 snap_save
if stepNo = 490 snap_save
done
vibe log_pose
set pos 0
pack points pos takeIndex
set point 100
vibe check_joint
world point xx yy zz
pack points pos xx
pack points pos yy
pack points pos zz
add point 1
if point < 202 check_joint
spill points pos
if stepNo >= 2559 leave
done
