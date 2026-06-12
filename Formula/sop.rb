class Sop < Formula
  desc "Extract and format standard output from text and Excel files"
  homepage "https://github.com/benalbone/standard-output-parser"
  url "https://github.com/benalbone/standard-output-parser/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "3b1bf0381e17084668b58e387dad3b79184c9800b0e5e2a8257fc54ea7e7fc3b"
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
  end
end
