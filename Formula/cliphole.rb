class Cliphole < Formula
  desc "A tiny black hole for your clipboard history"
  homepage "https://github.com/nag-ryo/cliphole"
  url "https://github.com/nag-ryo/cliphole/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "d5558cd419c8d46bdc958064cb97f963d1ea793866414c025906ec15033512ed"
  license "MIT"

  depends_on "fzf"

  def install
    system "go", "build", "-o", bin/"cliphole", "./cmd/cliphole"
  end

  test do
    # 履歴ファイルの書き込み確認
    system "#{bin}/cliphole", "save", "brew test"
    assert_match "brew test", shell_output("cat ~/.cliphole/history.txt")
  end
end

