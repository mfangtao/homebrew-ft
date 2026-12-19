class FtLang < Formula
  desc "FT language toolchain — token-efficient language for AI"
  homepage "https://github.com/mfangtao/ft-lang"
  url "https://github.com/mfangtao/ft-lang/releases/download/v1.4.7/ft-portable.zip"
  version "1.4.7"
  sha256 "f4875e20134ce88400ae26c35aa8385aeb3891236091a095265ecbee9f5eb0dd"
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
