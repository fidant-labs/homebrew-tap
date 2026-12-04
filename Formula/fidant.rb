class Fidant < Formula
  desc "Send files end-to-end encrypted from the command-line"
  homepage "https://fidant.se"
  url "https://github.com/fidant-labs/homebrew-tap/releases/download/v0.1.0/fidant-0.1.0.tgz"
  sha256 "f0aee0c2be92b48cb3e32170effdb2b5d9ccae2fe86125ba3ed25809c6f945be"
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
