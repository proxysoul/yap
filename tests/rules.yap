-- rules.yap: tables, shared values and rules. ./yap tests/rules.yap r && ./r must print tests/rules.out
ticks 5
table pond 4 fish food
shared lake stock catch

rule stock start pond writes fish food
  fish = id * 3 + 2
  food = 10

rule feed tick pond: food > 0 writes food fish
  food -= 1
  fish += 1

rule fishing tick pond: fish > 6 writes fish lake.catch
  fish -= 2
  lake.catch += 2

rule restock tick: lake.catch > 10 writes lake.catch lake.stock
  lake.catch -= 10
  lake.stock += 1

rule tally end pond
  print "pond", id, fish, food

rule report end
  print "catch", lake.catch, "stock", lake.stock
