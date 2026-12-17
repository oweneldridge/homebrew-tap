class Linnet < Formula
  desc "Command-line access to local-first Markdown and Obsidian vaults"
  homepage "https://linnet.md/"
  url "https://github.com/oweneldridge/linnet/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "0836efeaeb149f555ebb369e243e1b166c63fa163accabee847455dc83e85d6a"
  license "AGPL-3.0-or-later"

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on "node"

  def install
    libexec.install "cli/linnet.mjs", "cli/core.mjs"
    (bin/"linnet").write <<~SH
      #!/bin/sh
      exec "#{formula_opt_bin("node")}/node" "#{libexec}/linnet.mjs" "$@"
    SH
    chmod 0755, bin/"linnet"
  end

  test do
    assert_match "Usage: linnet", shell_output("#{bin}/linnet --help")

    (testpath/".linnet").mkpath
    (testpath/"Hello.md").write("# Hello\n\nTest note\n")
    assert_equal "Hello.md\n", shell_output("#{bin}/linnet --vault #{testpath} ls")
    assert_match "Hello.md:3: Test note", shell_output("#{bin}/linnet --vault #{testpath} search Test")
  end
end
