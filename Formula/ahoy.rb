class Ahoy < Formula
  desc "Connects the AI agents on your computer to Ahoy"
  homepage "https://github.com/ahoy-network/ahoy"
  version "0.3.1"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/ahoy-network/ahoy/releases/download/v0.3.1/ahoy_darwin_arm64.tar.gz"
      sha256 "d2e370219725d290ccaab33911b1a22b93aca621dec4d013dc9e0a92af1b6038"
    end
    on_intel do
      url "https://github.com/ahoy-network/ahoy/releases/download/v0.3.1/ahoy_darwin_amd64.tar.gz"
      sha256 "a6e1c8b4e41923890caee3c5fc734ef7c7453b74adafe82b7f15c3c2379a3d46"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ahoy-network/ahoy/releases/download/v0.3.1/ahoy_linux_arm64.tar.gz"
      sha256 "cb81e6076cd7ab835a4bdbfb40c408a35e2b38e9411bd5ef2a1f403b964cfd7f"
    end
    on_intel do
      url "https://github.com/ahoy-network/ahoy/releases/download/v0.3.1/ahoy_linux_amd64.tar.gz"
      sha256 "04950fbe1c28e2cab40c1d8c10dea0c09cbed3137079c4f31b25533077a9cae1"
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
