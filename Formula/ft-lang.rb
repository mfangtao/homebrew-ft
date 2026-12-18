class FtLang < Formula
  desc "FT language toolchain — token-efficient language for AI"
  homepage "https://github.com/mfangtao/ft-lang"
  url "https://github.com/mfangtao/ft-lang/releases/download/v1.4.1/ft-portable.zip"
  version "1.4.1"
  sha256 "6ac8126944bc7f6057bdafbdb3febcda28343d37ecb47163e96593dfe0e96494"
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
