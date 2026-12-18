# Discern's Homebrew formula for v0.3.0, made by packaging/homebrew/render-formula.sh in
# https://github.com/TannerLivingston/discern
# Each release replaces this file: change that script instead.
class Discern < Formula
  desc "Rips discs with MakeMKV, then names and files every title"
  homepage "https://github.com/TannerLivingston/discern"
  # The Linux build: on a Mac, on_macos below gives the Mac build instead.
  url "https://github.com/TannerLivingston/discern/releases/download/v0.3.0/discern-linux-x64.tar.gz"
  sha256 "51d34244bfa13db6f23b6cf7dc2c8d36faebe8fff9548f6cbd21949241882c26"
  license "GPL-3.0-only"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/TannerLivingston/discern/releases/download/v0.3.0/discern-macos-apple-silicon.tar.gz"
      sha256 "7dead023aed21478974073d2bdd03d4d8691cfd3279cfe4eaa6d0f1b262a9990"
    end
    on_intel do
      url "https://github.com/TannerLivingston/discern/releases/download/v0.3.0/discern-macos-intel.tar.gz"
      sha256 "37554d1f4acda7826da4ea7bab1d68e25746d2813c4caa2d3b4f55f47d613a4a"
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
