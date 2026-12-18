class FtLang < Formula
  desc "FT language toolchain — token-efficient language for AI"
  homepage "https://github.com/mfangtao/ft-lang"
  url "https://github.com/mfangtao/ft-lang/releases/download/v1.4.4/ft-portable.zip"
  version "1.4.4"
  sha256 "7e99665f2e057f2fc65a01ba7b9b3db9fa9ef02cad0ffe318ac25e6ee878bb44"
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
