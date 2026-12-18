-- instead.yap: rules replaced by what they do, or by name. ./yap tests/instead.yap i && ./i must print tests/instead.out
use rules.yap

instead tick pond: food > 0 writes fish food
  food -= 2
  fish += 1

instead fishing tick pond: fish > 6 writes lake.catch fish
  fish -= 3
  lake.catch += 3
