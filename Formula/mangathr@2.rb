class MangathrAT2 < Formula
  desc "Terminal utility for downloading manga with support for MangaDex & Cubari"
  homepage "https://github.com/browningluke/mangathr"
  url "https://github.com/browningluke/mangathr.git",
      tag:      "v2.7.2",
      revision: "d735e7022b90a5a86dc5ed0c1770083ca9717a81"
  license "MIT"

  keg_only :versioned_formula

  depends_on "git" => :build
  depends_on "go" => :build
  depends_on "make" => :build

  def install
    system "make"
    bin.install "bin/mangathr"

    generate_completions_from_executable(bin/"mangathr", "completion")
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/mangathr version 2>&1")
  end
end
