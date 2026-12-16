class KeyveilLinux < Formula
  desc "Keyveil's command for Linux machines on a Mac that runs Keyveil"
  homepage "https://github.com/echaouchna/keyveil-releases"
  version "0.1.0"

  depends_on :linux

  on_arm do
    url "https://github.com/echaouchna/keyveil-releases/releases/download/v#{version}/keyveil-linux-aarch64"
    sha256 "b59b24a9cbf62700608926ab13c1cd1d66dfaf8bbd5ba1a00dd43dfb8f12d543"
  end
  on_intel do
    url "https://github.com/echaouchna/keyveil-releases/releases/download/v#{version}/keyveil-linux-x86_64"
    sha256 "dac222d18bc695b66842ec17dfcca85f3cfc419d4460475d845586e40c8e6edd"
  end

  def install
    bin.install Dir["keyveil-linux-*"].first => "keyveil"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/keyveil --version")
  end
end
