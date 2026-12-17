class Igor < Formula
  desc "Lab assistant that builds, proves and reviews code changes with Claude"
  homepage "https://github.com/joshtronic/igor"
  url "https://github.com/joshtronic/igor/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "343ee807665221f6f17816ae3a5cf0e9ccc9c03ab163c7df7052d69a078e20bd"
  license "GPL-3.0-only"
  head "https://github.com/joshtronic/igor.git", branch: "main"

  depends_on "gh"
  depends_on "oven-sh/bun/bun"
  depends_on "tmux"

  def install
    libexec.install "src", "package.json", "tsconfig.json"
    (bin/"igor").write <<~SH
      #!/bin/sh
      exec "#{formula_opt_bin("oven-sh/bun/bun")}/bun" "#{libexec}/src/cli/main.ts" "$@"
    SH
  end

  def caveats
    <<~EOS
      Igor drives Claude Code, which installs as a cask:
        brew install --cask claude-code
    EOS
  end

  test do
    assert_match "usage: igor", shell_output("#{bin}/igor nope 2>&1", 2)
  end
end
