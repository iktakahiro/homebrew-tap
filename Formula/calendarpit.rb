class Calendarpit < Formula
  desc "Local Google Calendar-compatible API and OAuth server for development"
  homepage "https://iktakahiro.github.io/calendarpit/"
  version "0.9.7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/iktakahiro/calendarpit/releases/download/v0.9.7/calendarpit-0.9.7-darwin-arm64.tar.gz"
      sha256 "ffe0494b4a75e652583595a676fa1c5bfd06c5d6fef86b920f042b5ad62b63c3"
    end
    on_intel do
      url "https://github.com/iktakahiro/calendarpit/releases/download/v0.9.7/calendarpit-0.9.7-darwin-x64.tar.gz"
      sha256 "6a9a03824b47a85a29d7a087767d75c88d4f8d0915ee4f8ab45e6c651a4468b4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/iktakahiro/calendarpit/releases/download/v0.9.7/calendarpit-0.9.7-linux-arm64.tar.gz"
      sha256 "3ebb5ff8c7a4a108b3495df4ff1f0e05dfdb01f7e546f8197ec48a3c1d123e7b"
    end
    on_intel do
      url "https://github.com/iktakahiro/calendarpit/releases/download/v0.9.7/calendarpit-0.9.7-linux-x64.tar.gz"
      sha256 "46eedebe44a72734a05aa76a3b325dcdf2727072a76660577d0a32428c8afd41"
    end
  end

  def install
    bin.install "bin/calendarpit"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/calendarpit --version").strip
  end
end
