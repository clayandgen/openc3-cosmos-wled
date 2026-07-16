# Helper for scripting the WLED target from Script Runner.
#   load_utility 'WLED/lib/wled.rb'
#   wled = Wled.new
#   wled.on
#   wled.color(255, 0, 0)
# See the OpenC3 scripting guide for more information.

require 'openc3/script'

class Wled
  def initialize(target_name = 'WLED')
    @target_name = target_name
  end

  def on
    cmd("#{@target_name} POWER with STATE ON")
  end

  def off
    cmd("#{@target_name} POWER with STATE OFF")
  end

  def toggle
    cmd("#{@target_name} TOGGLE")
  end

  # brightness: 0-255
  def brightness(value)
    cmd("#{@target_name} BRIGHTNESS with BRIGHTNESS #{value}")
  end

  # red/green/blue: 0-255
  def color(red, green, blue)
    cmd("#{@target_name} COLOR with RED #{red}, GREEN #{green}, BLUE #{blue}")
  end

  # fx: effect index, speed/intensity: 0-255
  def effect(fx, speed: 128, intensity: 128)
    cmd("#{@target_name} EFFECT with FX #{fx}, SPEED #{speed}, INTENSITY #{intensity}")
  end

  def palette(index)
    cmd("#{@target_name} PALETTE with PALETTE #{index}")
  end

  def preset(id)
    cmd("#{@target_name} PRESET with PRESET #{id}")
  end

  # Force a fresh telemetry read and return the STATE packet as a hash
  def refresh_state
    cmd("#{@target_name} GET_STATE")
    wait(0.5)
    tlm_packet("#{@target_name} STATE")
  end

  def refresh_info
    cmd("#{@target_name} GET_INFO")
    wait(0.5)
    tlm_packet("#{@target_name} INFO")
  end
end
