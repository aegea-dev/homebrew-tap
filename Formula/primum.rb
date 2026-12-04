# Homebrew formula for primum, written by primum's release workflow.
#
# Ships the prebuilt binaries from the GitHub release; each was run on a
# clean machine before the release was published.
class Primum < Formula
  desc "Prioritized work items as plain markdown files, with a CLI and a local web board"
  homepage "https://github.com/aegea-dev/primum"
  version "0.5.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/aegea-dev/primum/releases/download/v#{version}/primum-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "88ed461f4b8e7ac52a7d38bb5bff4d4db7cfde7bce13a54f50a85fd9e4c91a8b"
    end
    on_intel do
      url "https://github.com/aegea-dev/primum/releases/download/v#{version}/primum-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "35f9dc90d59626b3be43531105104a821a3a1dca73b480cce912dd40b370fbb4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aegea-dev/primum/releases/download/v#{version}/primum-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e3267cd94a194fd3f6708bb947272f4439ded2b0cc1150141dffeb5e3e481f65"
    end
    on_arm do
      url "https://github.com/aegea-dev/primum/releases/download/v#{version}/primum-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "06476769b851e1a33132d136f8937b5f9c52c4dcd312bdde0b1bac11d129b625"
    end
  end

  def install
    bin.install "primum"
  end

  def caveats
    <<~EOS
      primum serve opens the board in your browser.
    EOS
  end

  test do
    assert_match "primum #{version}", shell_output("#{bin}/primum --version")
  end
end
