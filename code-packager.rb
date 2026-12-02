class CodePackager < Formula
  desc "A set of bash scripts that package and unpack your codebase into and from a single JSON file, ready to be analyzed and understood by large language models (LLMs) like GPT, Claude, Command R, and Gemini"
  homepage "https://github.com/yohasebe/code-packager"
  url "https://github.com/yohasebe/code-packager/archive/refs/tags/v0.3.2.tar.gz"
  version "0.3.2"
  sha256 "bcba7c711d17d77097b45d7ae3ce3892bce86c1463ad5a7bb1e24dc554aa42f1"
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
