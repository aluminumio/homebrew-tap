class Doorkeeper < Formula
  desc "Manage Doorkeeper communities and events from the terminal"
  homepage "https://www.doorkeeper.jp"
  version "0.1.0"

  on_macos do
    # The macOS binary links these Homebrew libraries dynamically; the release
    # workflow in doorkeeper/doorkeeper-cli checks it links nothing else.
    depends_on "bdw-gc"
    depends_on "gmp"
    depends_on "openssl@4"
    depends_on "pcre2"

    on_arm do
      url "https://github.com/aluminumio/homebrew-tap/releases/download/dk-v0.1.0/dk-darwin-arm64"
      sha256 "75ee6aa9ca23a1961108b44c4a61b19ada28b7369b3d7d919f459c040e9667d3"
    end
  end

  on_linux do
    # A static binary: no dependencies.
    on_intel do
      url "https://github.com/aluminumio/homebrew-tap/releases/download/dk-v0.1.0/dk-linux-x86_64"
      sha256 "c828d7e913944639f62bba285850e722c66f5fbac96568c119fa40188f45d8c6"
    end
  end

  def install
    bin.install Dir["dk-*"].first => "dk"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dk --version")
  end
end
