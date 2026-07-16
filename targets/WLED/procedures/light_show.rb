# WLED Light Show
# A sequenced show for the WLED target: color wipes, strobes, moving effects,
# palette cycling, and a brightness-pulse finale. Run from Script Runner.
#
#   Target -> WLED, Procedure -> light_show.rb
#
# Tweak SHOW_BRIGHTNESS and the sleep durations to taste.

load_utility 'WLED/lib/wled.rb'

wled = Wled.new
SHOW_BRIGHTNESS = 200

# Named colors (R, G, B)
COLORS = {
  red:     [255, 0, 0],
  orange:  [255, 110, 0],
  yellow:  [255, 220, 0],
  green:   [0, 255, 0],
  cyan:    [0, 200, 255],
  blue:    [0, 0, 255],
  magenta: [255, 0, 200],
  white:   [255, 255, 255],
}

def banner(text)
  puts "=" * 50
  puts "  #{text}"
  puts "=" * 50
end

# ---------------------------------------------------------------------------
# Intro: fade up on solid warm white
# ---------------------------------------------------------------------------
banner("Light show starting")
wled.on
wled.effect(0)            # Solid
wled.color(*COLORS[:white])
(0..SHOW_BRIGHTNESS).step(20) do |b|
  wled.brightness(b)
  wait(0.08)
end
wled.brightness(SHOW_BRIGHTNESS)
wait(0.5)

# ---------------------------------------------------------------------------
# Act 1: solid color wipe through the rainbow
# ---------------------------------------------------------------------------
banner("Act 1 - Color wipe")
wled.effect(3, speed: 220)  # Wipe
%i[red orange yellow green cyan blue magenta].each do |name|
  wled.color(*COLORS[name])
  wait(0.9)
end

# ---------------------------------------------------------------------------
# Act 2: police strobe (red / blue)
# ---------------------------------------------------------------------------
banner("Act 2 - Strobe")
wled.effect(23, speed: 255, intensity: 255) # Strobe
6.times do
  wled.color(*COLORS[:red])
  wait(0.35)
  wled.color(*COLORS[:blue])
  wait(0.35)
end

# ---------------------------------------------------------------------------
# Act 3: moving effects showcase
# ---------------------------------------------------------------------------
banner("Act 3 - Moving effects")
# [effect index, seconds] - see cmd.txt for the full effect list
[
  [9,   4],   # Rainbow
  [40,  4],   # Scanner
  [8,   4],   # Colorloop
  [66,  5],   # Fire 2012
  [101, 5],   # Pacifica
].each do |fx, secs|
  wled.effect(fx, speed: 180, intensity: 200)
  wait(secs)
end

# ---------------------------------------------------------------------------
# Act 4: palette cycling under a noise effect
# ---------------------------------------------------------------------------
banner("Act 4 - Palette cycle")
wled.effect(70, speed: 160, intensity: 200) # Noise 1
[6, 8, 11, 13, 46, 54].each do |pal|         # Party, Lava, Rainbow, Sunset, ...
  wled.palette(pal)
  wait(2.5)
end

# ---------------------------------------------------------------------------
# Finale: brightness pulses on Rainbow, then fade out
# ---------------------------------------------------------------------------
banner("Finale")
wled.palette(0) # Default
wled.effect(9, speed: 255, intensity: 255) # Rainbow, fast
4.times do
  (40..SHOW_BRIGHTNESS).step(30)  { |b| wled.brightness(b); wait(0.05) }
  (SHOW_BRIGHTNESS.downto(40)).step(30) { |b| wled.brightness(b); wait(0.05) }
end

# Fade down and turn off
wled.effect(0)
wled.color(*COLORS[:white])
SHOW_BRIGHTNESS.downto(0).step(15) do |b|
  wled.brightness(b)
  wait(0.06)
end
wled.off
banner("Light show complete")
