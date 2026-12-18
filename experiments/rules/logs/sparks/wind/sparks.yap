ticks 4000000000
use screen.yap
use fountain.yap
use look.yap

rule wind tick spark: life > 0 writes x
  x += 24
