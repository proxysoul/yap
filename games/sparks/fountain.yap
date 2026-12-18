table spark 16384 x y vx vy life
shared world gravity floor
shared fountain x y pin next rate burst

rule setup start writes world.gravity world.floor fountain.rate fountain.x fountain.y
  world.gravity = 14
  world.floor = 396
  fountain.rate = 56
  fountain.x = 320
  fountain.y = 300

rule wander tick: fountain.pin == 0 writes fountain.x fountain.y
  u = now * 3 % 800
  if u > 400 {
    u = 800 - u
  }
  w = now * 2 % 280
  if w > 140 {
    w = 280 - w
  }
  fountain.x = 120 + u
  fountain.y = 220 + w

rule hold tick: fountain.pin > 0 writes fountain.pin
  fountain.pin -= 1

rule emit tick writes spark.x spark.y spark.vx spark.vy spark.life fountain.next fountain.burst
  n = fountain.rate + fountain.burst
  fountain.burst = 0
  while n > 0 {
    i = fountain.next
    roll dx 640
    roll up 900
    roll age 90
    spark.x[i] = fountain.x * 256
    spark.y[i] = fountain.y * 256
    spark.vx[i] = dx - 320
    spark.vy[i] = 0 - up - 500
    spark.life[i] = 165 + age
    fountain.next = (i + 1) % 16384
    n -= 1
  }

rule fly tick spark: life > 0 writes x y vy life
  x += vx
  y += vy
  vy += world.gravity
  if life > 2 {
    life -= 2
  } else {
    life = 0
  }
  if x >= 163840 {
    life = 0
  }

rule bounce tick spark: life > 0 && y >= world.floor * 256 && vy < 0x80000000 writes y vy
  y = world.floor * 256
  vy = 0 - vy * 5 / 8
