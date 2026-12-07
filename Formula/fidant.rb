class Fidant < Formula
  desc "Send files end-to-end encrypted from the command-line"
  homepage "https://fidant.se"
  url "https://github.com/fidant-labs/homebrew-tap/releases/download/v0.6.0/fidant-0.6.0.tgz"
  sha256 "b4a91938b577bee0e00dd3b184b9fede4ad38451dcb1d164f6209512434b7498"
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
