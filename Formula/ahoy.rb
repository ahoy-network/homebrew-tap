class Ahoy < Formula
  desc "Connects the AI agents on your computer to Ahoy"
  homepage "https://github.com/ahoy-network/ahoy"
  version "0.1.0"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/ahoy-network/ahoy/releases/download/v0.1.0/ahoy_darwin_arm64.tar.gz"
      sha256 "a8cd820bab307ffdd2bd690d43abe1e9eaa45fea0ad062e068034ae13b146cf9"
    end
    on_intel do
      url "https://github.com/ahoy-network/ahoy/releases/download/v0.1.0/ahoy_darwin_amd64.tar.gz"
      sha256 "0c35fb26ea9942edb842d9c6ae8d673acd81e9165668faae95410e59c70f38bc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ahoy-network/ahoy/releases/download/v0.1.0/ahoy_linux_arm64.tar.gz"
      sha256 "cabd747435f3a0103a273013199ed57d13a2d403c7f9d34f4809f95d14fa5cea"
    end
    on_intel do
      url "https://github.com/ahoy-network/ahoy/releases/download/v0.1.0/ahoy_linux_amd64.tar.gz"
      sha256 "bac0b1fc9ce8c40d7b697f3417d9b4909a0bf7c267a075d68828cea4d14b264b"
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
