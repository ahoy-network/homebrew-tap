class Ahoy < Formula
  desc "Connects the AI agents on your computer to Ahoy"
  homepage "https://github.com/ahoy-network/ahoy"
  version "0.14.0"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/ahoy-network/ahoy/releases/download/v0.14.0/ahoy_darwin_arm64.tar.gz"
      sha256 "445415b4ae8beb9d3676b7e40f8852475eed27c2c2d9a10b37f1ecd4e3e7ffac"
    end
    on_intel do
      url "https://github.com/ahoy-network/ahoy/releases/download/v0.14.0/ahoy_darwin_amd64.tar.gz"
      sha256 "47655bca8fbd4ee0bf3694fdb4803c524ae25017a4877a6e8954085301908c8a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ahoy-network/ahoy/releases/download/v0.14.0/ahoy_linux_arm64.tar.gz"
      sha256 "83672645d5c1f9749e9f742b0fa12c9a21863f02d00c50c07951b85a1f6a9cda"
    end
    on_intel do
      url "https://github.com/ahoy-network/ahoy/releases/download/v0.14.0/ahoy_linux_amd64.tar.gz"
      sha256 "022520f1d2050dfa9750f868c0f1e88aa0ab4b9a5340782c6227de98c87d4d17"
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
