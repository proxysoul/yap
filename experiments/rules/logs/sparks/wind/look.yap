formula fire t = t + t * t / 255 * 256 + t * t / 255 * t / 255 * 65536
formula ice t = t * t / 255 * t / 255 + t * t / 255 * 256 + t * 65536

rule draw tick spark: life > 0 writes screen.color
  px = x >> 8
  py = y >> 8
  if px < 640 && py < 400 {
    t = life
    if t > 255 {
      t = 255
    }
    if view.mode == 0 {
      screen.color[py * 640 + px] = fire(t)
    } else {
      screen.color[py * 640 + px] = ice(t)
    }
  }

rule input tick writes fountain.x fountain.y fountain.pin fountain.burst view.mode world.gravity
  loop {
    feel ev a b
    if ev == 0 {
      break
    }
    if ev == 9 {
      dip 0
    }
    if ev == 2 {
      fountain.x = a
      fountain.y = b
      fountain.pin = 240
      fountain.burst = 600
    }
    if ev == 1 && a == ' ' {
      fountain.burst = 900
    }
    if ev == 1 && a == 'c' {
      view.mode = 1 - view.mode
    }
    if ev == 1 && a == 'g' {
      world.gravity = 0 - world.gravity
    }
    if ev == 1 && a == 'q' {
      dip 0
    }
  }

rule show tick
  paint screen.color
  nap 16
