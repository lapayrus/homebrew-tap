class Suzi < Formula
  desc "HTTP client for .http files that keeps secrets out of its output"
  homepage "https://github.com/lapayrus/suzi-http"
  version "2.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lapayrus/suzi-http/releases/download/v2.4.0/suzi-2.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "689d9ec3bcfb83dc94ba7e7d48c0196d73c3c9083542e64066fc950e941659b2"
    end
    on_intel do
      url "https://github.com/lapayrus/suzi-http/releases/download/v2.4.0/suzi-2.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "7479f2d4eb0248f3ee2b1a08f28d46fac9759d52e9c3c98bdc1f0c9ee203e6f3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lapayrus/suzi-http/releases/download/v2.4.0/suzi-2.4.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "52e15530a4a0d4d8450a20ab1ba1de4ca2827aa5e22e40aeec89c1171a9dbf7d"
    end
    on_intel do
      url "https://github.com/lapayrus/suzi-http/releases/download/v2.4.0/suzi-2.4.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "eac3d450a8321e2899c32fc7081e66c3a0baacf5ff4f2b1c93a870247c35c9c7"
    end
  end

  def install
    bin.install "suzi"
    generate_completions_from_executable(bin/"suzi", "completions")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/suzi --version")
  end
end
