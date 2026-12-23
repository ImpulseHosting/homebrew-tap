class Impulsemail < Formula
  desc "Official zero-dependency CLI for ImpulseMail (doctor, send, Domain Shield, templates & CI gates)"
  homepage "https://docs.impulsemail.io/developers/sdks"
  url "https://github.com/ImpulseHosting/impulsemail-cli/archive/refs/tags/v1.1.0.tar.gz"
  sha256 "a33eab3036064fbf194eeb5355d6aeda507fed1f0097d73d3434c289ba858e50"
  license "MIT"

  depends_on "node"

  def install
    libexec.install "bin/impulsemail.mjs", "package.json", "README.md", "LICENSE"
    (bin/"impulsemail").write <<~SH
      #!/bin/bash
      exec "#{Formula["node"].opt_bin}/node" "#{libexec}/impulsemail.mjs" "$@"
    SH
  end

  test do
    assert_match "impulsemail-cli/1.1.0", shell_output("#{bin}/impulsemail --version")
  end
end
