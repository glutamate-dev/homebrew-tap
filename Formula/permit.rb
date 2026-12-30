class Permit < Formula
  desc "Let coding agents read AWS safely and ask before each change"
  homepage "https://github.com/glutamate-dev/permit"
  url "https://github.com/glutamate-dev/permit/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "2c8ba7325ee58bed415d4c916a4945e198fb9f7e9321b4dc8b3d405c31ce2aea"
  license "MIT"
  head "https://github.com/glutamate-dev/permit.git", branch: "main"

  livecheck do
    url :stable
    strategy :github_latest
  end

  bottle do
    root_url "https://ghcr.io/v2/glutamate-dev/tap"
    manifest_sha256 "8bcfa5934e2be9f5c3bad5b30787dd0a49bff391ec771ccc7bd7b950f46217f6"
    sha256 cellar: :any_skip_relocation, arm64_tahoe: "8f21e891f7b0f90a6dd4a36a6b9fb40fa421d81b66cd905dd4c8aa9742a78b71"
  end

  depends_on "go" => :build
  depends_on :macos

  deny_network_access!

  def fetch
    system "go", "mod", "download"
  end

  def install
    system "go", "build", *std_go_args
  end

  def caveats
    <<~EOS
      Protect every Claude Code and Codex session with:
        permit on

      Before you uninstall Permit, remove what that added with:
        permit off
    EOS
  end

  test do
    assert_match "deny_read", shell_output("#{bin}/permit codex-file")
    assert_match "permit on", shell_output("#{bin}/permit help")
  end
end
