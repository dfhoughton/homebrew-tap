class Jobrog < Formula
  desc "Command-line time tracking and note taking utility"
  homepage "https://github.com/dfhoughton/jobrog"
  url "https://github.com/dfhoughton/jobrog/archive/refs/tags/2.0.4.tar.gz"
  sha256 "5b685350125a20eb5e239455ef008a7b526afe8db35b7b4ab3951fd8099c38f1"
  revision 3

  depends_on "rust" => :build

  def install
    system "cargo", "install", "--locked", "--root", prefix, "--path", "."
  end

  test do
    # color codes mess with the test
    system bin/"job", "-d", "test", "configure", "--color", "false"
    system bin/"job", "-d", "test", "configure", "--precision", "0"
    # create a greppable record
    system bin/"job", "-d", "test", "add", "testing", "jobrog"
    # with a time which will be 0
    system bin/"job", "-d", "test", "done"
    output = shell_output "#{bin}/job -d test summary"
    assert_match(/0\s+testing jobrog/, output)
  end
  bottle do
    root_url "https://github.com/dfhoughton/jobrog/releases/download/2.0.4/"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "2a6c187babfab482f49e8c9285ffb7c5d4bc9add8de54ef6c87ce816a1fc4130"
    sha256 cellar: :any_skip_relocation, sequoia: "9a3c448c0c69d903dfd6098d92ac71795fd9249fc23307ffafd566e5035b44e4"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "be20d28925ca610eb04fc141c210a00400d4ee89c6d8797938fe4eb9f5716fba"
  end
end
