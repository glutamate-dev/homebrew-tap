class Permit < Formula
  desc "Let coding agents read AWS safely and ask before each change"
  homepage "https://github.com/glutamate-dev/permit"
  url "https://github.com/glutamate-dev/permit/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "430ddea084f1a466417411fb57873a5f9a5f5d5ca72b959bba6bfb15718e30ad"
  license "MIT"
  head "https://github.com/glutamate-dev/permit.git", branch: "main"

  livecheck do
    url :stable
    strategy :github_latest
  end

  bottle do
    root_url "https://ghcr.io/v2/glutamate-dev/tap"
    rebuild 1
    manifest_sha256 "463601a90441e80fbb855fa9562d7e4903baa4dda9900bd41a619af37ac6d30e"
    sha256 cellar: :any_skip_relocation, arm64_tahoe: "5a5cc8aefc5c40278492835ec029babeb8a160cad5a1b12b3e398d3a44555b61"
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
