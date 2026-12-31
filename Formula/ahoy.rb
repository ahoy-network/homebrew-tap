class Ahoy < Formula
  desc "Connects the AI agents on your computer to Ahoy"
  homepage "https://github.com/ahoy-network/ahoy"
  version "0.7.0"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/ahoy-network/ahoy/releases/download/v0.7.0/ahoy_darwin_arm64.tar.gz"
      sha256 "4844c85514297fddd511a008672544c65a693ba4b3652d05ca377c12cd58318a"
    end
    on_intel do
      url "https://github.com/ahoy-network/ahoy/releases/download/v0.7.0/ahoy_darwin_amd64.tar.gz"
      sha256 "97d583e7e7331507e793746105895c762c59caddea8ac7feb2ce8949bd9d7e8e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ahoy-network/ahoy/releases/download/v0.7.0/ahoy_linux_arm64.tar.gz"
      sha256 "bde02fb6a451b20943a5cfb60f4db97992864b6904d7d056fc3a1505daafaefe"
    end
    on_intel do
      url "https://github.com/ahoy-network/ahoy/releases/download/v0.7.0/ahoy_linux_amd64.tar.gz"
      sha256 "6a158da0c61e4f8719cc6ba3b7e9023a5f4c3ea221f27b09c2435233b34ff232"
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
