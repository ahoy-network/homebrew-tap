class Ahoy < Formula
  desc "Connects the AI agents on your computer to Ahoy"
  homepage "https://github.com/ahoy-network/ahoy"
  version "0.12.0"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/ahoy-network/ahoy/releases/download/v0.12.0/ahoy_darwin_arm64.tar.gz"
      sha256 "268f552d39caeac153a98f534c31e452e956cb70bdcc0f8f62f9562feaf984ce"
    end
    on_intel do
      url "https://github.com/ahoy-network/ahoy/releases/download/v0.12.0/ahoy_darwin_amd64.tar.gz"
      sha256 "83b185cbabad67e01444de17bbd1e1ce7edaefda22ed084e37777d5c534976db"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ahoy-network/ahoy/releases/download/v0.12.0/ahoy_linux_arm64.tar.gz"
      sha256 "fd5ef1caf70b958cdbaaee886d8314613126155b151a98ae94dad26ff4c754f2"
    end
    on_intel do
      url "https://github.com/ahoy-network/ahoy/releases/download/v0.12.0/ahoy_linux_amd64.tar.gz"
      sha256 "5ca19bc33488784d8360ff0466bb33086f4d0f551cc6d8e964d956082a9e59dd"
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
