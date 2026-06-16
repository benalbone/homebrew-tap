class Sop < Formula
  desc "Extract and format standard output from text and Excel files"
  homepage "https://github.com/benalbone/standard-output-parser"
  url "https://github.com/benalbone/standard-output-parser/archive/refs/tags/v0.3.0.tar.gz"
  sha256 "e2b37477bdc77de05a029846a92536294c37738e5a58c223357dce80096be138"
  license "MIT"

  depends_on "go" => :build

  def install
    system "go", "build",
      *std_go_args(ldflags: "-s -w -X main.version=#{version}"),
      "./cmd/sop"
  end

  test do
    (testpath/"input.txt").write("00000000|1234567890123")
    assert_match version.to_s, shell_output("#{bin}/sop --version")
    assert_equal "'00000000','1234567890123'\n",
      shell_output("#{bin}/sop --no-copy #{testpath}/input.txt 2>/dev/null")
    assert_equal "'00000000','1234567890123'\n",
      pipe_output("#{bin}/sop --no-copy - 2>/dev/null", "00000000|1234567890123", 0)

    quiet_stderr = testpath/"quiet.stderr"
    assert_equal "'00000000','1234567890123','123456'\n",
      pipe_output("#{bin}/sop --no-copy - 2>#{quiet_stderr}", "00000000|1234567890123|123456", 0)
    assert_empty quiet_stderr.read

    warnings = shell_output("#{bin}/sop --warnings --no-copy #{testpath}/input.txt 2>&1 >/dev/null")
    assert_match "Found 2 barcodes: 2 standard, 0 nonstandard.", warnings
    assert_match "Clipboard copy disabled.", warnings
  end
end
