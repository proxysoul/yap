ticks 4000000000
use screen.yap
use fountain.yap
use look.yap

shared jet x y rate next

rule jet_setup start writes jet.x jet.y jet.rate
  jet.x = 560
  jet.y = 380
  jet.rate = 56

rule jet_emit tick writes spark.x spark.y spark.vx spark.vy spark.life jet.next
  n = jet.rate
  while n > 0 {
    i = jet.next
    roll lft 400
    roll up 900
    roll age 90
    spark.x[i] = jet.x * 256
    spark.y[i] = jet.y * 256
    spark.vx[i] = 0 - lft - 150
    spark.vy[i] = 0 - up - 500
    spark.life[i] = 165 + age
    jet.next = (i + 1) % 16384
    n -= 1
  }
