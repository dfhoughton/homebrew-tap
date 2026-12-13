class Ranagrams < Formula
  desc "Anagram discovery tool"
  homepage "https://github.com/dfhoughton/ranagrams"
  url "https://github.com/dfhoughton/ranagrams/archive/refs/tags/2.0.1.tar.gz"
  sha256 "250e162d6782f93b583079848f3206b39414c285f02c63ccc6e4180c8e4004e1"
  license "GPL-2.0-only"

  depends_on "rust" => :build

  def install
    system "cargo", "install", "--locked", "--root", prefix, "--path", "."
  end

  test do
    assert_match "rana", shell_output("#{bin}/rana --version")
  end
  bottle do
    root_url "https://github.com/dfhoughton/ranagrams/releases/download/2.0.1/"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "bf107089284b47b68ddace31bdb43f818160ee758cb3d9f77b10135031652e58"
    sha256 cellar: :any_skip_relocation, sequoia: "7cbf517710105ff92cb04bc5d1726ebfd059c394a450f21ebf753b3b6ea9b7ff"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "cbc1b5a53a6fb22961bace21560c7a3fae249c43c930bebcde70a5579443a195"
  end
end
