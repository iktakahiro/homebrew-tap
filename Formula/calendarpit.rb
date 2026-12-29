class Calendarpit < Formula
  desc "Local Google Calendar-compatible API and OAuth server for development"
  homepage "https://iktakahiro.github.io/calendarpit/"
  version "0.9.8"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/iktakahiro/calendarpit/releases/download/v0.9.8/calendarpit-0.9.8-darwin-arm64.tar.gz"
      sha256 "0a47414315284d690254099c4fd1ea6e924c3cb85ab9fc237e38f23cb669bb0b"
    end
    on_intel do
      url "https://github.com/iktakahiro/calendarpit/releases/download/v0.9.8/calendarpit-0.9.8-darwin-x64.tar.gz"
      sha256 "544b41902af391e20d84d3ce3912a600342657bc4b50c77daa46c6dee53f8261"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/iktakahiro/calendarpit/releases/download/v0.9.8/calendarpit-0.9.8-linux-arm64.tar.gz"
      sha256 "867b24cf2f7a4d52ae1c8771e46ad6dec930885c0e13dcc209069a0f74be1c17"
    end
    on_intel do
      url "https://github.com/iktakahiro/calendarpit/releases/download/v0.9.8/calendarpit-0.9.8-linux-x64.tar.gz"
      sha256 "876194deccca2975e41e08e7c41d2a6bf980f3b49f7193159203d3c739f068c0"
    end
  end

  def install
    bin.install "bin/calendarpit"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/calendarpit --version").strip
  end
end
