class Inkscale < Formula
  desc "Upscale manga chapters with Real-ESRGAN and encode them as JPEG XL"
  homepage "https://github.com/browningluke/inkscale"
  url "https://github.com/browningluke/inkscale.git",
      tag:      "v1.2.0",
      revision: "8c3dec1f0ab9bb2071cabf4644b68fbcde295924"
  license "MIT"
  head "https://github.com/browningluke/inkscale.git", branch: "main"

  depends_on "go" => :build
  depends_on "make" => :build
  depends_on "jpeg-xl"

  def install
    system "make", "VERSION=v#{version}"
    bin.install "bin/inkscale"

    generate_completions_from_executable(bin/"inkscale", "completion")
  end

  def caveats
    <<~EOS
      inkscale needs upscayl-bin and the Real-ESRGAN models, which Homebrew doesn't ship.
      See https://github.com/browningluke/inkscale#install
    EOS
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/inkscale --version")
  end
end
