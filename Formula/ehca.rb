# Template for the tap's Formula/ehca.rb; `just publish-brew` fills in the placeholders.
class Ehca < Formula
  desc "Issues gematik TI test cards: eGK, HBA and SMC-B certificates and card images"
  homepage "https://github.com/gematik/homebrew-tap"
  license "Apache-2.0"

  # Released for Apple silicon Macs and x86_64 Linux only. Homebrew allows url only
  # in an architecture block inside an OS block. The unsupported architecture of each
  # OS gets that OS's binary too, only so the formula still loads there and the arch
  # requirement refuses it with a clear message.
  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/gematik/homebrew-tap/releases/download/ehca-v0.6.0/ehca-0.6.0-aarch64-apple-darwin"
      sha256 "92e6e815bbb57e4fd66190208c897a5aa5fa5fbb7bf4afa2ce32b08be5a80f7a"
    end
    on_intel do
      url "https://github.com/gematik/homebrew-tap/releases/download/ehca-v0.6.0/ehca-0.6.0-aarch64-apple-darwin"
      sha256 "92e6e815bbb57e4fd66190208c897a5aa5fa5fbb7bf4afa2ce32b08be5a80f7a"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    on_intel do
      url "https://github.com/gematik/homebrew-tap/releases/download/ehca-v0.6.0/ehca-0.6.0-x86_64-unknown-linux-gnu"
      sha256 "41f3f4fbfd6d8a4ad8ded4a9c08f23a5dc51e8233357d327950fa012b68613d4"
    end
    on_arm do
      url "https://github.com/gematik/homebrew-tap/releases/download/ehca-v0.6.0/ehca-0.6.0-x86_64-unknown-linux-gnu"
      sha256 "41f3f4fbfd6d8a4ad8ded4a9c08f23a5dc51e8233357d327950fa012b68613d4"
    end
  end

  def install
    # The release assets are bare executables, downloaded without the executable bit.
    binary = Dir["ehca-*"].first
    chmod 0755, binary
    bin.install binary => "ehca"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/ehca version").strip
  end
end
