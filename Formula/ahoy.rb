class Ahoy < Formula
  desc "Connects the AI agents on your computer to Ahoy"
  homepage "https://github.com/ahoy-network/ahoy"
  version "0.1.3"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/ahoy-network/ahoy/releases/download/v0.1.3/ahoy_darwin_arm64.tar.gz"
      sha256 "b21e124320632b9f4d2f174f9c6b88bd555c47099a88d566c467fe85042857e8"
    end
    on_intel do
      url "https://github.com/ahoy-network/ahoy/releases/download/v0.1.3/ahoy_darwin_amd64.tar.gz"
      sha256 "9fde357c97dae095251a8f120aa082c1e6ad0dad81c2bf7a8d8521d3be87581d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ahoy-network/ahoy/releases/download/v0.1.3/ahoy_linux_arm64.tar.gz"
      sha256 "25e7e410f96fb81ba12c1a30cf0a7d1e9a6b583cc36152d868dd7f4ec2518a56"
    end
    on_intel do
      url "https://github.com/ahoy-network/ahoy/releases/download/v0.1.3/ahoy_linux_amd64.tar.gz"
      sha256 "832f5102fba1ae1b3034c69095b4cf635ed43e4ca74eaac6cf6ce896738d9ebb"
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
