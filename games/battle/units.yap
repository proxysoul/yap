table unit 262144 x y vx vy hp side
table cell 4096 a b
shared tally zero one sum

formula hash i = i * 2654435761

rule spawn start unit writes x y vx vy hp side
  side = id & 1
  h = hash(id)
  if side == 0 {
    x = 16384 + (h >> 8) % 8192
  } else {
    x = 40960 + (h >> 8) % 8192
  }
  y = 4096 + (h >> 4) % 57344
  vx = 1024
  vy = 1024
  hp = 100

rule clear tick cell writes a b
  a = 0
  b = 0

rule census tick unit: hp > 0 writes cell.a cell.b
  k = (y >> 10) * 64 + (x >> 10)
  if side == 0 {
    cell.a[k] += 1
  } else {
    cell.b[k] += 1
  }

rule fight tick unit: hp > 0 writes hp
  k = (y >> 10) * 64 + (x >> 10)
  if side == 0 {
    foe = cell.b[k]
    own = cell.a[k]
  } else {
    foe = cell.a[k]
    own = cell.b[k]
  }
  if foe > own {
    d = (foe - own) / 2 + 1
    if d >= hp {
      hp = 0
    } else {
      hp -= d
    }
  }

rule steer tick unit: hp > 0 writes vx vy
  tx = 4096
  if side == 0 {
    tx = 61440
  }
  ty = 8192 + (hash(id) >> 16) % 49152
  if tx > x {
    vx += 12
  } else {
    vx -= 12
  }
  if ty > y {
    vy += 8
  } else {
    vy -= 8
  }
  if vx > 1280 { vx = 1280 }
  if vx < 768 { vx = 768 }
  if vy > 1280 { vy = 1280 }
  if vy < 768 { vy = 768 }

rule move tick unit: hp > 0 writes x y
  nx = x + vx
  if nx < 1024 { nx = 1024 }
  if nx > 66559 { nx = 66559 }
  x = nx - 1024
  ny = y + vy
  if ny < 1024 { ny = 1024 }
  if ny > 66559 { ny = 66559 }
  y = ny - 1024

rule respawn tick unit: hp == 0 writes x y vx vy hp
  h = hash(id + now * 40503)
  if side == 0 {
    x = 16384 + (h >> 8) % 8192
  } else {
    x = 40960 + (h >> 8) % 8192
  }
  y = 4096 + (h >> 4) % 57344
  vx = 1024
  vy = 1024
  hp = 100

rule count end unit writes tally.zero tally.one tally.sum
  tally.sum = tally.sum * 31 + x + y * 3 + vx * 5 + vy * 7 + hp * 11
  if hp > 0 {
    if side == 0 {
      tally.zero += 1
    } else {
      tally.one += 1
    }
  }

rule report end
  print "alive", tally.zero, tally.one, "sum", tally.sum
