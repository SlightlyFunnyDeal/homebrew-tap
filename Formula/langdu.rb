class Langdu < Formula
  desc "Chinese reader with a pop-up dictionary and read-aloud voices"
  homepage "https://github.com/SlightlyFunnyDeal/langdu"
  url "https://github.com/SlightlyFunnyDeal/langdu/releases/download/v0.1.0/langdu-universal-apple-darwin.zip"
  sha256 "26dc76f595d37522948ba34d7d95dd1d28047550ee2566a6b059885e2d466c3a"
  license any_of: ["MIT", "Apache-2.0"]

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on :macos

  def install
    prefix.install "LangDu.app"
    # Scripts, not links: the window's program starts the langdu beside it, and
    # from inside the app it keeps its icon and name in the Dock.
    programs = prefix/"LangDu.app/Contents/MacOS"
    bin.write_exec_script programs/"langdu", programs/"langdu-desktop"
    generate_completions_from_executable(programs/"langdu", "completions")
    (man1/"langdu.1").write Utils.safe_popen_read(programs/"langdu", "man")
  end

  def caveats
    <<~EOS
      LangDu.app is in #{opt_prefix}. To open it from Launchpad or Spotlight:
        mkdir -p ~/Applications
        ln -sf #{opt_prefix}/LangDu.app ~/Applications/LangDu.app
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/langdu --version")
  end
end
