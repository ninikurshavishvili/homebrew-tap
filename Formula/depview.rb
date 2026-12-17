class Depview < Formula
  desc "Show dependency trees for Swift packages, Xcode projects and CocoaPods"
  homepage "https://github.com/ninikurshavishvili/depview"
  url "https://github.com/ninikurshavishvili/depview/archive/refs/tags/v1.2.0.tar.gz"
  sha256 "1b30ac8b58cc77315af192532471d8dce9819c3be877efc7a107ace31074bfea"
  license "MIT"

  # swift-tools-version 6.0 needs Xcode 16; depview itself needs macOS 13.
  depends_on xcode: ["16.0", :build]
  depends_on macos: :ventura

  def install
    system "swift", "build", "--disable-sandbox", "--configuration", "release", "--product", "depview"
    bin.install ".build/release/depview"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/depview --version")
    # An empty folder is a user error: exit code 1 and a message with a hint.
    output = shell_output("#{bin}/depview tree #{testpath} 2>&1", 1)
    assert_match "No Package.swift or Xcode project", output
  end
end
