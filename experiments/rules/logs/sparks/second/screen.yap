table screen 256000 color
shared view mode

rule open start
  window 640 400 Sparks
  seed

rule fade tick screen writes color
  color = ((color >> 1) & 0x7F7F7F) + ((color >> 2) & 0x3F3F3F)
