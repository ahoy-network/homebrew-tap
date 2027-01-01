class Ahoy < Formula
  desc "Connects the AI agents on your computer to Ahoy"
  homepage "https://github.com/ahoy-network/ahoy"
  version "0.10.0"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/ahoy-network/ahoy/releases/download/v0.10.0/ahoy_darwin_arm64.tar.gz"
      sha256 "4648e7b1acba0d16406fa8afee5c276ad765ea632cbbb2820e89625bd5b7d45f"
    end
    on_intel do
      url "https://github.com/ahoy-network/ahoy/releases/download/v0.10.0/ahoy_darwin_amd64.tar.gz"
      sha256 "67b3d8eb6a02d95ae31ad5bef45146fccb8dcda5fa0d252aa154c1f5221fb06c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ahoy-network/ahoy/releases/download/v0.10.0/ahoy_linux_arm64.tar.gz"
      sha256 "c468ca9c8751c0559ad08ab1b0cce53b08396f22378b2a3eb7c90c898ff397d5"
    end
    on_intel do
      url "https://github.com/ahoy-network/ahoy/releases/download/v0.10.0/ahoy_linux_amd64.tar.gz"
      sha256 "51e75d92501adc6f3249e8a5ad962acdbb4947b407c02bf3e8bf27eb8f2d2e5e"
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
