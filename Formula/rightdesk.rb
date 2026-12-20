class Rightdesk < Formula
  desc "CLI for the RightDesk API"
  homepage "https://github.com/aluminumio/rightdesk-cli"
  version "0.4.0"

  on_macos do
    on_arm do
      url "https://github.com/aluminumio/rightdesk-cli/releases/download/v0.4.0/rd-darwin-arm64"
      sha256 "c35d78bb89019e1f2d6b529141a6aebf73ee9830506f43f89efe737d983a21fb"

      def install
        bin.install "rd-darwin-arm64" => "rd"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aluminumio/rightdesk-cli/releases/download/v0.4.0/rd-linux-x86_64"
      sha256 "cf1faa69b191cc9550a30b1f9ba35e147edb63eefa6b9e2d770c919619038190"

      def install
        bin.install "rd-linux-x86_64" => "rd"
      end
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rd --version")
  end
end
