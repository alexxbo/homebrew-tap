class Dibs < Formula
  desc "Exclusive leases of simulators, emulators, devices and ports on one Mac"
  homepage "https://github.com/alexxbo/dibs"
  url "https://github.com/alexxbo/dibs/releases/download/v0.1.0/dibs-cli-0.1.0.tgz"
  sha256 "1e01415e55f76364df4350fdefe9c18e190eb1cec76c9508f4f8fdd3d8257092"
  license "MIT"
  revision 1

  depends_on "node@24"

  def install
    system "npm", "install", *std_npm_args
    # The shebang runs whichever node is first on PATH; the command needs the Node this formula depends on.
    inreplace "#{libexec}/lib/node_modules/dibs-cli/dist/cli.js",
              "#!/usr/bin/env -S node", "#!#{Formula["node@24"].opt_bin}/node"
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    assert_match "dibs", shell_output("#{bin}/dibs --help")
    assert_match "dibs", shell_output("#{bin}/machine --help")
  end
end
