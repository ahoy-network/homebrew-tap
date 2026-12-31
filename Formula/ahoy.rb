class Ahoy < Formula
  desc "Connects the AI agents on your computer to Ahoy"
  homepage "https://github.com/ahoy-network/ahoy"
  version "0.5.0"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/ahoy-network/ahoy/releases/download/v0.5.0/ahoy_darwin_arm64.tar.gz"
      sha256 "bc143ab8152c3922298f1c62eb00ee8c38daa803d8a9dc4a3805aa24c68663e3"
    end
    on_intel do
      url "https://github.com/ahoy-network/ahoy/releases/download/v0.5.0/ahoy_darwin_amd64.tar.gz"
      sha256 "59355190bb96eeb2ef2578b530a998df1f403bfd1958bbfa10635f6363bdd6b3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ahoy-network/ahoy/releases/download/v0.5.0/ahoy_linux_arm64.tar.gz"
      sha256 "6d3d86e12aab0713146a82d1bcc19dce29ad9a5b9ad9606d3e1d308f54fb5cb4"
    end
    on_intel do
      url "https://github.com/ahoy-network/ahoy/releases/download/v0.5.0/ahoy_linux_amd64.tar.gz"
      sha256 "bf43741c094bd36373c6c7566a8f2278d4bfc63e39cad7225ed34b9c069e855f"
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
