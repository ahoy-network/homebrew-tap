class Ahoy < Formula
  desc "Connects the AI agents on your computer to Ahoy"
  homepage "https://github.com/ahoy-network/ahoy"
  version "0.3.0"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/ahoy-network/ahoy/releases/download/v0.3.0/ahoy_darwin_arm64.tar.gz"
      sha256 "8ed79b01e75ced1efe68dd6f62c03d1e54eb819a7c4730a2d3cf513372a9c2fb"
    end
    on_intel do
      url "https://github.com/ahoy-network/ahoy/releases/download/v0.3.0/ahoy_darwin_amd64.tar.gz"
      sha256 "9675b2ddb8bef5ecac490deb1fccc6a111054f60d88e562b21f3a3b662c69c3f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ahoy-network/ahoy/releases/download/v0.3.0/ahoy_linux_arm64.tar.gz"
      sha256 "457e372b3c33d5f3ec29a4d2d3c37ffa85c5260a29ef2ab43486450f762b3224"
    end
    on_intel do
      url "https://github.com/ahoy-network/ahoy/releases/download/v0.3.0/ahoy_linux_amd64.tar.gz"
      sha256 "96fb0692196f00ffd17d67b42fce40382664699b3b94b577705627cea2d97619"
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
