class Logid < Formula
  desc "Remap Logitech mouse side buttons to switch macOS Desktops"
  homepage "https://github.com/v3rm0n/logid"
  url "https://github.com/v3rm0n/logid/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "761985f46b62b191c2a445fa30a4a396f8f1d9c431aab8cca312da5d49905492"
  license "MIT"

  depends_on :macos

  uses_from_macos "swift" => :build

  def install
    system "swift", "build", "--configuration", "release", "--disable-sandbox"
    bin.install ".build/release/logid"
  end

  service do
    run opt_bin/"logid"
    run_at_load true
    keep_alive true
    process_type :interactive
    log_path var/"log/logid.log"
    error_log_path var/"log/logid.log"
  end

  def caveats
    <<~EOS
      Start LogID as your logged-in user and grant Accessibility access to:
        #{opt_bin}/logid
      in System Settings → Privacy & Security → Accessibility.
    EOS
  end

  test do
    assert_match "Usage: logid", shell_output("#{bin}/logid --help")
  end
end
