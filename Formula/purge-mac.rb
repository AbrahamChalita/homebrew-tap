class PurgeMac < Formula
  desc "Reversible Mac cleaner with previews and undo"
  homepage "https://github.com/AbrahamChalita/purge"
  url "https://github.com/AbrahamChalita/purge/releases/download/v0.1.0/purge-mac-0.1.0-macos-arm64.tar.gz"
  sha256 "fcc592127e8326db7be61c692ab087836ba904887ff5ad73f69d36325ad19cd0"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  def install
    bin.install "purge-mac"
    pkgshare.install "LICENSE", "THIRD-PARTY-NOTICES.md", "licenses"
  end

  def caveats
    <<~EOS
      Staged items stay in ~/.purge-mac. Restore them with purge-mac undo
      before you uninstall.
    EOS
  end

  test do
    assert_equal "purge-mac #{version}", shell_output("#{bin}/purge-mac --version").strip
    ENV["HOME"] = testpath.realpath
    (testpath/"Library/Caches/pip").mkpath
    (testpath/"Library/Caches/pip/entry").write "cache"
    assert_match '"name":"pip","measured":true', shell_output("#{bin}/purge-mac scan --json")
    assert_path_exists testpath/"Library/Caches/pip/entry"
  end
end
