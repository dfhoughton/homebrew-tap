class Jobrog < Formula
  desc "Command-line time tracking and note taking utility"
  homepage "https://github.com/dfhoughton/jobrog"
  url "https://github.com/dfhoughton/jobrog/archive/refs/tags/2.0.2.tar.gz"
  sha256 "0271a0c731a64dd10f9f2d1e48bd3a1344c8b1a8c634829d208cb312f827330a"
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
    root_url "https://github.com/dfhoughton/jobrog/releases/download/2.0.2/"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "bdad8351c9b21d60f21219df5418ede745524d96a9f1b5a1803aec88dd114c14"
    sha256 cellar: :any_skip_relocation, sequoia: "7f477decbf7b3376a46bd8d7ca8590e1cf52609e13045315098791395e36a850"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "073daaf2ff0fdde62b3efe28c1c964692d4c436e14c8d6e03cf8c6a6ec196200"
  end
end
