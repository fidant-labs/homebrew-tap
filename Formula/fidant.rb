class Fidant < Formula
  desc "Send files end-to-end encrypted from the command-line"
  homepage "https://fidant.se"
  url "https://github.com/fidant-labs/homebrew-tap/releases/download/v0.19.0/fidant-0.19.0.tgz"
  sha256 "50ae84579472a1e9e42c816337792b982c15b7563d53c823ea8ed46dcb2b2e81"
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
