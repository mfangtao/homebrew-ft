class FtLang < Formula
  desc "FT language toolchain — token-efficient language for AI"
  homepage "https://github.com/mfangtao/ft-lang"
  url "https://github.com/mfangtao/ft-lang/releases/download/v1.4.6/ft-portable.zip"
  version "1.4.6"
  sha256 "63095cec97f695be9ad6f1d0938177a002ff8e2b95c1f3b1e821d60f652c8a2f"
  license "MIT"
  depends_on "python@3.12"

  def install
    libexec.install Dir["*"]
    (bin/"ft").write <<~EOS
      #!/bin/bash
      exec "#{Formula["python@3.12"].opt_bin}/python3" "#{libexec}/ft.pyz" "$@"
    EOS
    chmod 0755, bin/"ft"
  end

  test do
    assert_match "usage", shell_output("#{bin}/ft --help 2>&1")
  end
end
