class Scotfree < Formula
  desc "Retirement planner for the terminal and a window"
  homepage "https://github.com/SlightlyFunnyDeal/scotfree"
  url "https://github.com/SlightlyFunnyDeal/scotfree/releases/download/v1.3.0/scotfree-universal-apple-darwin.zip"
  sha256 "80e3fab7f0c818ebc93490a63298c3fbe72ad081b1790eae8fc21d1bd78b69ca"
  license any_of: ["MIT", "Apache-2.0"]

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on :macos

  def install
    bin.install "scotfree"
    # The app keeps its icon and name in the Dock; its binary is on PATH too.
    prefix.install "ScotFree.app"
    bin.install_symlink prefix/"ScotFree.app/Contents/MacOS/scotfree-desktop"
    generate_completions_from_executable(bin/"scotfree", "completions")
    (man1/"scotfree.1").write Utils.safe_popen_read(bin/"scotfree", "man")
  end

  def caveats
    <<~EOS
      ScotFree.app is in #{opt_prefix}. To open it from Launchpad or Spotlight:
        mkdir -p ~/Applications
        ln -sf #{opt_prefix}/ScotFree.app ~/Applications/ScotFree.app
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/scotfree --version")
  end
end
