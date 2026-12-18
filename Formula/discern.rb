# Discern's Homebrew formula for v0.3.1, made by packaging/homebrew/render-formula.sh in
# https://github.com/TannerLivingston/discern
# Each release replaces this file: change that script instead.
class Discern < Formula
  desc "Rips discs with MakeMKV, then names and files every title"
  homepage "https://github.com/TannerLivingston/discern"
  # The Linux build: on a Mac, on_macos below gives the Mac build instead.
  url "https://github.com/TannerLivingston/discern/releases/download/v0.3.1/discern-linux-x64.tar.gz"
  sha256 "0fcfd51e3c890643b8444f2b2897539fd7670147b123eea417804a249d4a1859"
  license "GPL-3.0-only"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/TannerLivingston/discern/releases/download/v0.3.1/discern-macos-apple-silicon.tar.gz"
      sha256 "79415016910e6ff70f0659b938eab4e287ca43f674e90ee77b7d3c53a7683304"
    end
    on_intel do
      url "https://github.com/TannerLivingston/discern/releases/download/v0.3.1/discern-macos-intel.tar.gz"
      sha256 "4b1cdd41008abfc657fd87ee33a478eea12dab44f91ad9b1834eeb0c17ef6179"
    end
  end

  # There's only an x64 build for Linux. Homebrew refuses it on ARM, with a message saying why.
  on_linux do
    depends_on arch: :x86_64
  end

  def install
    bin.install "discern"
  end

  def caveats
    <<~EOS
      Discern needs MakeMKV, which Homebrew doesn't install. Download it from:
        https://www.makemkv.com/download/
      Quit the MakeMKV app before starting Discern: they can't both use the drive.
    EOS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/discern --version").strip

    help = shell_output("#{bin}/discern --help")
    assert_match "Usage:", help
    assert_match "discern --update", help
    assert_match "Discern/settings.json", help

    # With no terminal to ask its questions in, it says so and stops before looking for a drive.
    assert_match "run it in a terminal window", pipe_output("#{bin}/discern 2>&1", "", 1)
  end
end
