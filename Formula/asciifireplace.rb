class Asciifireplace < Formula
  include Language::Python::Shebang

  desc "Crackling ASCII fireplace for your terminal"
  homepage "https://github.com/thomaschaplin/asciifireplace"
  url "https://github.com/thomaschaplin/asciifireplace/archive/refs/tags/v1.0.1.tar.gz"
  sha256 "091f060f4461bd4bdcfa6453e28c0c48e341b8f3529f73568af572183e441bbd"
  license "MIT"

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
