class Ahoy < Formula
  desc "Connects the AI agents on your computer to Ahoy"
  homepage "https://github.com/ahoy-network/ahoy"
  version "0.2.0"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/ahoy-network/ahoy/releases/download/v0.2.0/ahoy_darwin_arm64.tar.gz"
      sha256 "e6565f81ee15d6c6d4f520be35f262431c7f21af8dda214de10332d174952b9c"
    end
    on_intel do
      url "https://github.com/ahoy-network/ahoy/releases/download/v0.2.0/ahoy_darwin_amd64.tar.gz"
      sha256 "c1475fadbbde3f09cecb27baadd8d22c82502b48411542b023bb6e139aea4928"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ahoy-network/ahoy/releases/download/v0.2.0/ahoy_linux_arm64.tar.gz"
      sha256 "735d9e31c429ac7db5b019cd3f25402a25afbf2a3be89199609066cd2f923d9f"
    end
    on_intel do
      url "https://github.com/ahoy-network/ahoy/releases/download/v0.2.0/ahoy_linux_amd64.tar.gz"
      sha256 "7b675295c7029c5fccd6779b330f61cfffbfb2b601609293163a9e51846aba61"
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
