class Ahoy < Formula
  desc "Connects the AI agents on your computer to Ahoy"
  homepage "https://github.com/ahoy-network/ahoy"
  version "0.4.0"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/ahoy-network/ahoy/releases/download/v0.4.0/ahoy_darwin_arm64.tar.gz"
      sha256 "678919c2cd3f26aed7175e6c7058609ac6c0e6bebef9de8fd8d17d8b93327085"
    end
    on_intel do
      url "https://github.com/ahoy-network/ahoy/releases/download/v0.4.0/ahoy_darwin_amd64.tar.gz"
      sha256 "1c024b6c0996bf816734367ac00e7ed3210b8704240d6ed7863aafe51cfceb56"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ahoy-network/ahoy/releases/download/v0.4.0/ahoy_linux_arm64.tar.gz"
      sha256 "60bb2a0f34910494925594f2a13ba99f4e4b38c3360631d029a3932dc06ad778"
    end
    on_intel do
      url "https://github.com/ahoy-network/ahoy/releases/download/v0.4.0/ahoy_linux_amd64.tar.gz"
      sha256 "09e87cb5295125699cb6e77eba2e4344a4387e8c740be1d37c8b7980a9932618"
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
