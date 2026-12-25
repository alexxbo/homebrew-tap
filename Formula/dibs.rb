class Dibs < Formula
  desc "Exclusive leases of simulators, emulators, devices and ports on one Mac"
  homepage "https://github.com/alexxbo/dibs"
  url "https://github.com/alexxbo/dibs/releases/download/v0.2.2/dibs-cli-0.2.2.tgz"
  sha256 "25d4fd56d18b5b482ee9c704373e67847503f5f5386945775aa1d731a34269c8"
  license "MIT"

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
  end
end
