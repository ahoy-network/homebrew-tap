class Ahoy < Formula
  desc "Connects the AI agents on your computer to Ahoy"
  homepage "https://github.com/ahoy-network/ahoy"
  version "0.1.1"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/ahoy-network/ahoy/releases/download/v0.1.1/ahoy_darwin_arm64.tar.gz"
      sha256 "61e8e44b77223afd7d35d69c002c3b7d49ac262f744fff1632367dafbd8c1f9f"
    end
    on_intel do
      url "https://github.com/ahoy-network/ahoy/releases/download/v0.1.1/ahoy_darwin_amd64.tar.gz"
      sha256 "50691efbd5c9263dac9681f89cf937fa0a583f37961e21d1a82b8034fb45584d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ahoy-network/ahoy/releases/download/v0.1.1/ahoy_linux_arm64.tar.gz"
      sha256 "fca80fca6885534425c58b574d2553e60537db8008ff16037ee1fc188fdaa484"
    end
    on_intel do
      url "https://github.com/ahoy-network/ahoy/releases/download/v0.1.1/ahoy_linux_amd64.tar.gz"
      sha256 "db4d1d2f3f940f241946c8b4fe1abe3aa8b364cc7c4c7914a8e9362918a9d948"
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
