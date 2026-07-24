# WLED Drip Show: slow red Drip intro, a Fireworks climax, a slow blue/green settle.
# Run from Script Runner: Target -> WLED, Procedure -> drip_show.rb

load_utility 'WLED/lib/wled.rb'

wled = Wled.new
SHOW_BRIGHTNESS = 220

def banner(text)
  puts "=" * 50
  puts "  #{text}"
  puts "=" * 50
end

# fx, palette, speed, intensity, seconds to hold
def play(wled, fx, pal, speed, intensity, secs)
  wled.palette(pal)
  wled.effect(fx, speed: speed, intensity: intensity)
  wait(secs)
end

banner("Drip show - the calm")
wled.on
wled.brightness(0)        # start all black
wait(2)
wled.brightness(SHOW_BRIGHTNESS)
[
  [96,  35, 5,   60,  6],  # Drip + Fire (red, very slow)
  [104, 13, 60,  120, 8],  # Sunrise + Sunset
].each { |fx, pal, sx, ix, s| play(wled, fx, pal, sx, ix, s) }

banner("Drip show - the build")
[
  [66,  35, 150, 170, 4],  # Fire 2012 + Fire
  [91,  8,  180, 190, 4],  # Bouncing Balls + Lava
  [76,  41, 200, 210, 4],  # Meteor + Magred
].each { |fx, pal, sx, ix, s| play(wled, fx, pal, sx, ix, s) }

banner("Drip show - the climax")
[
  [42,  35, 240, 240, 4],  # Fireworks + Fire
  [89,  11, 255, 255, 4],  # Fireworks Starburst + Rainbow
].each { |fx, pal, sx, ix, s| play(wled, fx, pal, sx, ix, s) }

banner("Drip show - the long goodbye")
[
  [43,  9,  90,  150, 4],  # Rain + Ocean
  [77,  10, 60,  120, 4],  # Meteor Smooth + Forest
  [96,  9,  5,   60,  8],  # Drip + Ocean (blue, back to slow)
].each { |fx, pal, sx, ix, s| play(wled, fx, pal, sx, ix, s) }

wled.off
banner("Drip show complete")
