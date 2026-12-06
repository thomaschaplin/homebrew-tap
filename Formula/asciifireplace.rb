class Asciifireplace < Formula
  include Language::Python::Shebang

  desc "Crackling ASCII fireplace for your terminal"
  homepage "https://github.com/thomaschaplin/asciifireplace"
  url "https://github.com/thomaschaplin/asciifireplace/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "b46bdf1a228a44f0484238ff2a1187d675239f1da46078c5179d511c4bf718c2"
  license "GPL-2.0-or-later"

  depends_on "python@3.15"

  def install
    rewrite_shebang detected_python_shebang, "asciifireplace"
    bin.install "asciifireplace"
  end

  test do
    assert_equal "asciifireplace #{version}", shell_output("#{bin}/asciifireplace --version").strip
    assert_match "[___", shell_output("#{bin}/asciifireplace --snapshot")
  end
end
