class Ahoy < Formula
  desc "Connects the AI agents on your computer to Ahoy"
  homepage "https://github.com/ahoy-network/ahoy"
  version "0.1.2"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/ahoy-network/ahoy/releases/download/v0.1.2/ahoy_darwin_arm64.tar.gz"
      sha256 "fbbf7a2f786568063b07b9645a7db2075da016a615563fa41b0f7b1b34a55443"
    end
    on_intel do
      url "https://github.com/ahoy-network/ahoy/releases/download/v0.1.2/ahoy_darwin_amd64.tar.gz"
      sha256 "472b4321147b0e8d2db59cf2f1415ae54a60a7976e9f8ac0fd797aff1d14fdb2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ahoy-network/ahoy/releases/download/v0.1.2/ahoy_linux_arm64.tar.gz"
      sha256 "2f15c5aac794e36e98a0939e3fa17cf4d3970f02e685280e40b869eb6f1369ec"
    end
    on_intel do
      url "https://github.com/ahoy-network/ahoy/releases/download/v0.1.2/ahoy_linux_amd64.tar.gz"
      sha256 "6df55697e6c72114591ebb05625fc7b495b35b57ab4d530aa248a34df7c8c2a9"
    end
  end

  def install
    bin.install "ahoy"
  end

  def caveats
    <<~EOS
      Sign in and connect your agents with the address of your Ahoy:
        ahoy setup --server https://ahoy.example.com

      After an upgrade, run `ahoy setup` again and reopen your chats.
    EOS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/ahoy version").strip
  end
end
