ticks 4000000000
use screen.yap
use fountain.yap
use look.yap

instead draw tick spark: life > 0 writes screen.color
  px = x >> 8
  py = y >> 8
  if px < 639 && py < 399 {
    t = life
    if t > 255 {
      t = 255
    }
    if view.mode == 0 {
      c = fire(t)
    } else {
      c = ice(t)
    }
    p = py * 640 + px
    screen.color[p] = c
    screen.color[p + 1] = c
    screen.color[p + 640] = c
    screen.color[p + 641] = c
  }
