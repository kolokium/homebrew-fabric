class HyperledgerFabricCaCli < Formula
  desc "Hyperledger Fabric CA is a Certificate Authority for Hyperledger Fabric"
  homepage "https://www.hyperledger.org/use/fabric"
  url "https://github.com/hyperledger/fabric/archive/refs/tags/v3.1.5.tar.gz"
  version "1.5.23"
  sha256 "318c1fde6aa6726b225e0a154732f8915bafe673e723e91e20e70d2cf690a630"
  license "Apache-2.0"

  def install
    system "./scripts/install-fabric.sh", "-f", "3.1.5", "-c", "1.5.23", "binary"
    bin.install "bin/fabric-ca-client"
    bin.install "bin/fabric-ca-server"
  end

  test do
    system "test", "-e", "#{bin}/fabric-ca-client"
    system "test", "-e", "#{bin}/fabric-ca-server"
  end
end
