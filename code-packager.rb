class CodePackager < Formula
  desc "A set of bash scripts that package and unpack your codebase into and from a single JSON file, ready to be analyzed and understood by large language models (LLMs) like GPT, Claude, Command R, and Gemini"
  homepage "https://github.com/yohasebe/code-packager"
  url "https://github.com/yohasebe/code-packager/archive/refs/tags/v0.3.3.tar.gz"
  version "0.3.3"
  sha256 "defda39e375dc0eb6354a979b5c9687f7593b1262cb7c042feebc3d9c931ce76"
  license "MIT"

  depends_on "git"
  depends_on "jq"

  def install
    bin.install "code-packager"
    bin.install "code-unpackager"
  end

  test do
    system "#{bin}/code-packager", "-v"
    system "#{bin}/code-unpackager", "-v"
  end
end
