class Ahoy < Formula
  desc "Connects the AI agents on your computer to Ahoy"
  homepage "https://github.com/ahoy-network/ahoy"
  version "0.13.0"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/ahoy-network/ahoy/releases/download/v0.13.0/ahoy_darwin_arm64.tar.gz"
      sha256 "a2f549fd1c7bb9d7d6c35439626225cfd8e7a98e644f779f0bfa91efbf4a4c23"
    end
    on_intel do
      url "https://github.com/ahoy-network/ahoy/releases/download/v0.13.0/ahoy_darwin_amd64.tar.gz"
      sha256 "442317e51687f343ad6e51aad406e66c01b448961c9da8e2cd6d2e1f03c7f924"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ahoy-network/ahoy/releases/download/v0.13.0/ahoy_linux_arm64.tar.gz"
      sha256 "a8da30c2a9dcea482d91b603c134ae485f5748c7b3fe250f2ef20aee67889918"
    end
    on_intel do
      url "https://github.com/ahoy-network/ahoy/releases/download/v0.13.0/ahoy_linux_amd64.tar.gz"
      sha256 "0ff8786949bddb3ea9b56f5072faa7b51877574b81f800d19b6d5d95d478e221"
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
