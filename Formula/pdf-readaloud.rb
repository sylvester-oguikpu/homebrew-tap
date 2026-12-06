class PdfReadaloud < Formula
  desc "Read the PDF open in macOS Preview aloud, from the page you're on"
  homepage "https://github.com/sylvester-oguikpu/pdf-readaloud"
  url "https://github.com/sylvester-oguikpu/pdf-readaloud/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "5e5bcb781117c3fd829b0a6a4a62c4ad85a6481c5e72d455b4b5db49ab4f9fa5"
  license "MIT"

  depends_on :macos

  def install
    system "./build.sh", prefix
  end

  def caveats
    <<~EOS
      Start the menu bar app, then allow Accessibility when macOS asks:
        pdf-readaloud menu
      Press Control-Option-S in Preview to start and stop reading.
      After an upgrade, macOS asks for Accessibility again.
    EOS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/pdf-readaloud version").strip
    assert_match "usage", shell_output("#{libexec}/pdf-lines 2>&1", 1)
  end
end
