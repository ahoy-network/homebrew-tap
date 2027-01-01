class Ahoy < Formula
  desc "Connects the AI agents on your computer to Ahoy"
  homepage "https://github.com/ahoy-network/ahoy"
  version "0.9.0"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/ahoy-network/ahoy/releases/download/v0.9.0/ahoy_darwin_arm64.tar.gz"
      sha256 "e313cc4615f806a90ef1eacc27290aa97c5be09360744d202bf0176d0b310a64"
    end
    on_intel do
      url "https://github.com/ahoy-network/ahoy/releases/download/v0.9.0/ahoy_darwin_amd64.tar.gz"
      sha256 "f03e676ebb4ba6604521356df24023bcc7bb633d140c051349c33e52987baa61"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ahoy-network/ahoy/releases/download/v0.9.0/ahoy_linux_arm64.tar.gz"
      sha256 "e2850379187852adf06be2469920cecd89ce7557bb9951a9c4576a50ce5db0b4"
    end
    on_intel do
      url "https://github.com/ahoy-network/ahoy/releases/download/v0.9.0/ahoy_linux_amd64.tar.gz"
      sha256 "0a55f140ecf238f72a5b4e932b9657e9fcdc382a57bdcfc7a8b15091b86575d3"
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
