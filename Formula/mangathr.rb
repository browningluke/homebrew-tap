class Mangathr < Formula
  desc "Terminal utility for downloading manga from MangaDex, MangaPlus, KManga & Cubari"
  homepage "https://github.com/browningluke/mangathr"
  url "https://github.com/browningluke/mangathr.git",
      tag:      "v3.5.0",
      revision: "a14f76f65c4230b3ff14394905672c893ffa7a11"
  license "MIT"
  head "https://github.com/browningluke/mangathr.git", branch: "v3"

  depends_on "git" => :build
  depends_on "go" => :build
  depends_on "make" => :build

  def install
    system "make", "VERSION=v#{version}"
    bin.install "bin/mangathr"

    generate_completions_from_executable(bin/"mangathr", "completion")
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/mangathr --version")
  end
end
