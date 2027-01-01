class Ahoy < Formula
  desc "Connects the AI agents on your computer to Ahoy"
  homepage "https://github.com/ahoy-network/ahoy"
  version "0.11.0"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/ahoy-network/ahoy/releases/download/v0.11.0/ahoy_darwin_arm64.tar.gz"
      sha256 "8e585d9786726b3ce2ec452324071d999a9597348bdb6d69f52b316595a30258"
    end
    on_intel do
      url "https://github.com/ahoy-network/ahoy/releases/download/v0.11.0/ahoy_darwin_amd64.tar.gz"
      sha256 "6540da4358f9a29dd080cb72852683c5e54e3cf4960623456c66b08bf4d0cff3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ahoy-network/ahoy/releases/download/v0.11.0/ahoy_linux_arm64.tar.gz"
      sha256 "31f9b8be5563da4b804f11bf2fa1b0c184ea3651c985a26e29fac2f240d11412"
    end
    on_intel do
      url "https://github.com/ahoy-network/ahoy/releases/download/v0.11.0/ahoy_linux_amd64.tar.gz"
      sha256 "bae1bc29a33691a75e7913973c3ad42c6616a6d04f6aaf7be2438c62824f040d"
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
