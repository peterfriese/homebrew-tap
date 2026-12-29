class Lickable < Formula
  desc "Apple-native SwiftUI design, AST audit, and environment discovery CLI"
  homepage "https://github.com/peterfriese/Lickable"
  version "1.1.0"
  license "Apache-2.0"

  url "https://github.com/peterfriese/Lickable/releases/download/v#{version}/lickable-#{version}-macos-universal.tar.gz"
  sha256 "6782882d2b50b935c0b6987a105cc9c8ee347675df51e6cc2f0c9a35f883231b"

  depends_on :macos

  def install
    bin.install "lickable"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lickable --version")
    assert_match "SELF-TEST PASSED", shell_output("#{bin}/lickable detect --self-test")
  end
end
