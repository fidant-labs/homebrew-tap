class Fidant < Formula
  desc "Send files end-to-end encrypted from the command-line"
  homepage "https://fidant.se"
  url "https://github.com/fidant-labs/homebrew-tap/releases/download/v0.13.0/fidant-0.13.0.tgz"
  sha256 "7b676547b7be4d7c4a6997d389b4fff6a349cb14044b418a2a61377b2c08d064"
  license "MIT"

  depends_on "node"

  def install
    # npm ci follows the tarball's npm-shrinkwrap.json, which pins node-datachannel's tree.
    # npm install --global, which std_npm_args alone gives, ignores it.
    libexec.install Dir["*"]
    cd libexec do
      system "npm", "ci", "--omit=dev", *std_npm_args(prefix: false)
    end
    bin.install_symlink libexec/"dist/fidant.mjs" => "fidant"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fidant --version")
  end
end
