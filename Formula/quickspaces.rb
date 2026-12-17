class Quickspaces < Formula
  desc "Switch macOS Spaces with Control and the arrow keys"
  homepage "https://github.com/HenryNguyen5/QuickSpaces"
  url "https://github.com/HenryNguyen5/QuickSpaces/archive/0e956b1279d3ffdc205e56bfd73427a0ca50f64a.tar.gz"
  version "1.0.0"
  sha256 "851d00861df01a14a536d3e05de1221995ad1082f938a388293281b72cda2586"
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
