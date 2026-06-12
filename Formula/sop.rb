class Sop < Formula
  desc "Extract and format standard output from text and Excel files"
  homepage "https://github.com/benalbone/standard-output-parser"
  url "https://github.com/benalbone/standard-output-parser/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "af3771238492342b693e0ccbf32ac7a62339869cf71d2eebe8f3d69f4eab6b88"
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
  end
end
