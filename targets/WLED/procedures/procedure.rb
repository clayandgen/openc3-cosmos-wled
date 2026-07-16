# Basic WLED smoke test: exercise each command and verify telemetry.
load_utility 'WLED/lib/wled.rb'

wled = Wled.new

# Turn on and confirm the device reports power on
wled.on
wait_check("WLED STATE POWER == true", 10)

# Full brightness, solid effect
wled.brightness(255)
wait_check("WLED STATE BRIGHTNESS == 255", 10)
wled.effect(0) # 0 = Solid

# Cycle through primary colors and verify each takes effect
[[255, 0, 0], [0, 255, 0], [0, 0, 255]].each do |r, g, b|
  wled.color(r, g, b)
  wait_check("WLED STATE RED == #{r}", 10)
  wait_check("WLED STATE GREEN == #{g}", 10)
  wait_check("WLED STATE BLUE == #{b}", 10)
  wait(1)
end

# Back to a calm warm white, then off
wled.color(255, 160, 0)
wled.brightness(64)
wait(2)
wled.off
wait_check("WLED STATE POWER == false", 10)
