# frozen_string_literal: true

cask "dac-volume" do
  version "0.2.2"
  sha256 "e039ac5c520f18f0c2b79984d842d74cfa9a86da0a2d20a32a2429ee2e028535"

  url "https://github.com/alexbabintsev/dac-volume/releases/download/v#{version}/dac-volume-#{version}.pkg"
  name "DAC Volume"
  desc "System volume control for USB DACs"
  homepage "https://github.com/alexbabintsev/dac-volume"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  pkg "dac-volume-#{version}.pkg"

  uninstall_postflight_steps do
    run "/usr/bin/killall", args: ["coreaudiod"], sudo: true, must_succeed: false
  end

  uninstall launchctl: "com.alexbabintsev.dacvolume.helper",
            pkgutil:   "com.alexbabintsev.dacvolume"

  caveats <<~EOS
    Choose the output whose name ends in "– Volume".
    The original output of the DAC is still listed: it bypasses the volume
    control and plays at full level.
  EOS
end
