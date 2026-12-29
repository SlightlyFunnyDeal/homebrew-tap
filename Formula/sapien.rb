class Sapien < Formula
  desc "Four-seat trading game for the terminal, run by cats"
  homepage "https://github.com/SlightlyFunnyDeal/sapien"
  url "https://github.com/SlightlyFunnyDeal/sapien/releases/download/v0.1.0/sapien-universal-apple-darwin.zip"
  sha256 "dadbb0dc027f5bee8d9092d594424339fdb52b80120ff8312c356eb5a2030c43"
  license any_of: ["MIT", "Apache-2.0"]

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on :macos

  def install
    bin.install "sapien"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sapien --version")
  end
end
