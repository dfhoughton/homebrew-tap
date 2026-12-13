class Ranagrams < Formula
  desc "Anagram discovery tool"
  homepage "https://github.com/dfhoughton/ranagrams"
  url "https://github.com/dfhoughton/ranagrams/archive/refs/tags/2.0.0.tar.gz"
  sha256 "ade7b95f81b5676b3265d793c0529ad7d413a919aefd0b8193a4bd519e785bdb"
  license "GPL-2.0-only"

  depends_on "rust" => :build

  def install
    system "cargo", "install", "--locked", "--root", prefix, "--path", "."
  end

  test do
    assert_match "rana", shell_output("#{bin}/rana --version")
  end
end
