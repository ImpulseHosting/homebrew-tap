class ImpulseCompute < Formula
  desc "Official CLI & local MCP server for ImpulseCompute Firecracker microVM cloud (installs impulse-compute and impulse)"
  homepage "https://docs.impulsecompute.io/cli"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ImpulseHosting/impulse-compute-cli/releases/download/v0.3.0/impulse-compute_0.3.0_darwin_arm64.tar.gz"
      sha256 "5e9485b095b398e8c78828c85eae8d00c7a42b9e66d307d42afdef471c70aaf2"
    end
    on_intel do
      url "https://github.com/ImpulseHosting/impulse-compute-cli/releases/download/v0.3.0/impulse-compute_0.3.0_darwin_amd64.tar.gz"
      sha256 "ad0560f3fbebcfa5377ca6426e7eb8213d48cfd13e4f92739d304e2140efed1e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ImpulseHosting/impulse-compute-cli/releases/download/v0.3.0/impulse-compute_0.3.0_linux_arm64.tar.gz"
      sha256 "b40d0ae0079b07de94a09c500f66c1dc1f401855e1f442ae8e613eac9392a707"
    end
    on_intel do
      url "https://github.com/ImpulseHosting/impulse-compute-cli/releases/download/v0.3.0/impulse-compute_0.3.0_linux_amd64.tar.gz"
      sha256 "0628260a8deddaaccaa16bc589061c7309a4fca4e0dfe6157ff171b8c53d53ac"
    end
  end

  def install
    bin.install "impulse-compute"
    bin.install_symlink "impulse-compute" => "impulse"
  end

  test do
    assert_match "0.3.0", shell_output("#{bin}/impulse-compute --help")
    assert_match "impulse 0.3.0", shell_output("#{bin}/impulse --help")
  end
end
