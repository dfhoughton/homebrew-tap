class Jobrog < Formula
  desc "Command-line time tracking and note taking utility"
  homepage "https://github.com/dfhoughton/jobrog"
  url "https://github.com/dfhoughton/jobrog/archive/refs/tags/2.0.3.tar.gz"
  sha256 "154c9eb871fcc11a64c381e0c30f62e79a962d6beffed4905279226d3abce69c"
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
    root_url "https://github.com/dfhoughton/jobrog/releases/download/2.0.3/"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "48827ec980d9b242ac565653ca88d1d78541f9d56c44f8423947e4903241df10"
    sha256 cellar: :any_skip_relocation, sequoia: "cfd582041456a7debcc6939b3e77832493ce02db37a04f603ece1d35eb4d7a85"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "5ea83ad3bdfe525a51e44f32ad990a8b53ea549200e1aa974f4f1b8930b4d396"
  end
end
