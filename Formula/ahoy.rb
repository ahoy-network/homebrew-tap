class Ahoy < Formula
  desc "Connects the AI agents on your computer to Ahoy"
  homepage "https://github.com/ahoy-network/ahoy"
  version "0.6.0"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/ahoy-network/ahoy/releases/download/v0.6.0/ahoy_darwin_arm64.tar.gz"
      sha256 "7e8400a7e302c781ce51d12896e8581927b5ec5b430cad469b413b1e36cfb009"
    end
    on_intel do
      url "https://github.com/ahoy-network/ahoy/releases/download/v0.6.0/ahoy_darwin_amd64.tar.gz"
      sha256 "da8785931ba31e8f7c6f48f89b2a682238cf4bb69cbc807e0b84c349c30c639a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ahoy-network/ahoy/releases/download/v0.6.0/ahoy_linux_arm64.tar.gz"
      sha256 "1195658dedee7c9d58cd48110f71ae730c8f7c12dffe862531d278ec50a6e61f"
    end
    on_intel do
      url "https://github.com/ahoy-network/ahoy/releases/download/v0.6.0/ahoy_linux_amd64.tar.gz"
      sha256 "3eee15b3e977b6e5b47384ab2d2ae8b100604b369f30e0a36ca799dd4889a645"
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
