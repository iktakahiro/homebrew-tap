class Calendarpit < Formula
  desc "Local Google Calendar-compatible API and OAuth server for development"
  homepage "https://iktakahiro.github.io/calendarpit/"
  version "0.9.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/iktakahiro/calendarpit/releases/download/v0.9.6/calendarpit-0.9.6-darwin-arm64.tar.gz"
      sha256 "c1ebc6aef6e6807f72a6f513257154a75600c077038aa2c0f918bc002cf868bf"
    end
    on_intel do
      url "https://github.com/iktakahiro/calendarpit/releases/download/v0.9.6/calendarpit-0.9.6-darwin-x64.tar.gz"
      sha256 "ecbe894105cea2679553542944da78be474791244a55139d6f2902b10c2c29b3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/iktakahiro/calendarpit/releases/download/v0.9.6/calendarpit-0.9.6-linux-arm64.tar.gz"
      sha256 "e365a9b0a3c0ef399629200129b9d8279bb412c48c91bcd198c1d0c30d3df202"
    end
    on_intel do
      url "https://github.com/iktakahiro/calendarpit/releases/download/v0.9.6/calendarpit-0.9.6-linux-x64.tar.gz"
      sha256 "36fe6050b237151c5035e6180e604b75e27c48ace3d34806ed88d8452db6b1a2"
    end
  end

  def install
    bin.install "bin/calendarpit"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/calendarpit --version").strip
  end
end
