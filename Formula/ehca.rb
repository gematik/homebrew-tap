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
      url "https://github.com/gematik/homebrew-tap/releases/download/ehca-v0.5.0/ehca-0.5.0-aarch64-apple-darwin"
      sha256 "7e7ff4196a0ab0f64453c9332ba6ad6ce139c4f4b8aae34ad076fb7526b8d57d"
    end
    on_intel do
      url "https://github.com/gematik/homebrew-tap/releases/download/ehca-v0.5.0/ehca-0.5.0-aarch64-apple-darwin"
      sha256 "7e7ff4196a0ab0f64453c9332ba6ad6ce139c4f4b8aae34ad076fb7526b8d57d"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    on_intel do
      url "https://github.com/gematik/homebrew-tap/releases/download/ehca-v0.5.0/ehca-0.5.0-x86_64-unknown-linux-gnu"
      sha256 "e3271f5ac69f0a8f383f703a9b290a46ee28ef3660019b52d9bd1f81ac2458e7"
    end
    on_arm do
      url "https://github.com/gematik/homebrew-tap/releases/download/ehca-v0.5.0/ehca-0.5.0-x86_64-unknown-linux-gnu"
      sha256 "e3271f5ac69f0a8f383f703a9b290a46ee28ef3660019b52d9bd1f81ac2458e7"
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
