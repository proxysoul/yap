-- tables.yap: rules reading and writing any row of another table. ./yap tests/tables.yap t && ./t must print tests/tables.out
ticks 3
table cell 8 heat
table probe 3 at seen
shared log hits

rule place start probe writes at
  at = id * 3 + 1

rule warm tick probe writes cell.heat log.hits
  cell.heat[at] += id + 1
  log.hits += 1

rule look end probe writes seen
  seen = cell.heat[at]
  print "probe", id, at, seen

rule total end
  s = 0
  i = 0
  while i < 8 {
    s += cell.heat[i]
    i += 1
  }
  print "sum", s, "hits", log.hits
