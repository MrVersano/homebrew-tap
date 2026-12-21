class Slate < Formula
  desc "Markdown editor for the macOS terminal"
  homepage "https://github.com/MrVersano/slate_cli"
  url "https://github.com/MrVersano/slate_cli/archive/refs/tags/v0.5.0.tar.gz"
  sha256 "1d3e7125a2c8c390f7e8154d688e5795ec17b3ad22d4cb0fe07856e1b29e848c"
  license "MIT"

  bottle do
    root_url "https://github.com/MrVersano/slate_cli/releases/download/v0.5.0"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "26db37994792962a76dd73e7df515894cdf0895621b7390c09331cc402c6e437"
    sha256 cellar: :any_skip_relocation, sequoia:       "ccb574ca2e4d9a0fe1487b7c5f28696c98b64ed8d344e04c72afc734a8886179"
  end

  depends_on macos: :sequoia

  uses_from_macos "swift" => :build

  def install
    system "swift", "build", *std_swift_args, "--force-resolved-versions"
    bin.install ".build/release/slate"
    libexec.install "scripts/smoke_test.rb"
    pkgshare.install "LICENSE"
    Dir[".build/checkouts/*/LICENSE", ".build/checkouts/tree-sitter/lib/src/unicode/LICENSE"].each do |path|
      (pkgshare/"licenses"/File.dirname(path).delete_prefix(".build/checkouts/")).install path
    end
  end

  test do
    system RbConfig.ruby, libexec/"smoke_test.rb", bin/"slate", version.to_s
  end
end
