class Ahoy < Formula
  desc "Connects the AI agents on your computer to Ahoy"
  homepage "https://github.com/ahoy-network/ahoy"
  version "0.8.0"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/ahoy-network/ahoy/releases/download/v0.8.0/ahoy_darwin_arm64.tar.gz"
      sha256 "c81347e58e85b62cf519a47894533141d39046f0a9dd537447d3e2d42fcdcd35"
    end
    on_intel do
      url "https://github.com/ahoy-network/ahoy/releases/download/v0.8.0/ahoy_darwin_amd64.tar.gz"
      sha256 "fadc0260d47af0992d406e8f7404c1494501a6970803bece74aa50a6eaa7f971"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ahoy-network/ahoy/releases/download/v0.8.0/ahoy_linux_arm64.tar.gz"
      sha256 "5849199edb9f1c7bb222dd1c4e06994ef4c643a55b8410f473e899aefe6fd3d3"
    end
    on_intel do
      url "https://github.com/ahoy-network/ahoy/releases/download/v0.8.0/ahoy_linux_amd64.tar.gz"
      sha256 "329467a1088813541ca8a66600b9f1d7d3060b3a41872019ecfe1bf79daac150"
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
