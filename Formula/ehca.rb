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
      url "https://github.com/gematik/homebrew-tap/releases/download/ehca-v0.5.1/ehca-0.5.1-aarch64-apple-darwin"
      sha256 "25ac742d67fe1dc83c7d12ff7b67911c4e174f34a05a9981f62acc3905e901a5"
    end
    on_intel do
      url "https://github.com/gematik/homebrew-tap/releases/download/ehca-v0.5.1/ehca-0.5.1-aarch64-apple-darwin"
      sha256 "25ac742d67fe1dc83c7d12ff7b67911c4e174f34a05a9981f62acc3905e901a5"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    on_intel do
      url "https://github.com/gematik/homebrew-tap/releases/download/ehca-v0.5.1/ehca-0.5.1-x86_64-unknown-linux-gnu"
      sha256 "fa63ad8b2edc074003fc40f631c00949d188f5fe69c1e28410660465ff078692"
    end
    on_arm do
      url "https://github.com/gematik/homebrew-tap/releases/download/ehca-v0.5.1/ehca-0.5.1-x86_64-unknown-linux-gnu"
      sha256 "fa63ad8b2edc074003fc40f631c00949d188f5fe69c1e28410660465ff078692"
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
