class Quickspaces < Formula
  desc "Switch macOS Spaces with Control and the arrow keys"
  homepage "https://github.com/HenryNguyen5/QuickSpaces"
  url "https://github.com/HenryNguyen5/QuickSpaces/archive/dce25476523070ef897af018d84b99bff4263966.tar.gz"
  version "1.0.1"
  sha256 "e95bbcaea8f56d99c38a7815b444273d73c2efa9d25b98b8471d937befbacf6a"
  license "MIT"

  depends_on macos: :sonoma

  def install
    system "make", "SIGN_IDENTITY=-"
    prefix.install "build/QuickSpaces.app"
  end

  def caveats
    <<~EOS
      Launch QuickSpaces
        open "#{opt_prefix}/QuickSpaces.app"
      Turn off Move left a space and Move right a space in Mission Control keyboard shortcuts.
    EOS
  end

  test do
    assert_path_exists prefix/"QuickSpaces.app/Contents/MacOS/QuickSpaces"
  end
end
