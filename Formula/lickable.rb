class Lickable < Formula
  desc "Apple-native SwiftUI design, AST audit, and environment discovery CLI"
  homepage "https://github.com/peterfriese/Lickable"
  version "1.0.0"
  license "Apache-2.0"

  url "https://github.com/peterfriese/Lickable/releases/download/v#{version}/lickable-#{version}-macos-universal.tar.gz"
  sha256 "b17ba54d24a0f12d032d568cfb0849e5211e39dcc0b8dfc6f6fa4d000dfe12f6"

  depends_on :macos

  def install
    bin.install "lickable"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lickable --version")
    assert_match "SELF-TEST PASSED", shell_output("#{bin}/lickable detect --self-test")
  end
end
