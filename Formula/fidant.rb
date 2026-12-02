require "language/node"

class Fidant < Formula
  include Language::Node::Shebang

  desc "Send files end-to-end encrypted from the command-line"
  homepage "https://fidant.se"
  url "https://github.com/fidant-labs/homebrew-tap/releases/download/v0.1.0/fidant-0.1.0.tgz"
  sha256 "bfe39a6105b668a36e309d469ef8e526262e96193c495e4be61d0c276670ee58"
  license "MIT"

  depends_on "node"

  def install
    # npm ci follows the tarball's npm-shrinkwrap.json, which pins node-datachannel's tree.
    # npm install --global, which std_npm_args alone gives, ignores it.
    libexec.install Dir["*"]
    cd libexec do
      system "npm", "ci", "--omit=dev", *std_npm_args(prefix: false)
    end
    rewrite_shebang detected_node_shebang, libexec/"dist/fidant.mjs"
    bin.install_symlink libexec/"dist/fidant.mjs" => "fidant"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fidant --version")
  end
end
