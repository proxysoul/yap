-- formula.yap: expressions many rules share. ./yap tests/formula.yap f && ./f must print tests/formula.out
ticks 3
table mill 4 heat stock
shared market ore price
formula half x = x / 2
formula grow x y = half(x) + y * 2 + market.price

rule setup start mill writes heat stock
  heat = id * 10 + 3
  stock = id + 1

rule warm tick mill: half(heat) < 20 writes heat
  heat += grow(stock, 1)

rule sell tick: market.ore < 100 writes market.ore market.price
  market.ore += half(market.ore + 9)
  market.price += 1

rule show end mill
  print "mill", id, heat

rule report end
  print "ore", market.ore, "price", market.price
