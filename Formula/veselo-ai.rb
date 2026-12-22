class VeseloAi < Formula
  desc "Zero-dependency CLI for Veselo AI (veselo.ai) — 205 AI models API & OAuth 2.1 MCP config wizard"
  homepage "https://veselo.ai"
  url "https://registry.npmjs.org/veselo-ai/-/veselo-ai-1.0.0.tgz"
  sha256 "94174e227b37925b1f081a2a06436d9ad8ffa4855a71f0257d5f67ba8c7384c1"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    output = shell_output("#{bin}/veselo-ai help")
    assert_match "veselo.ai", output
  end
end
