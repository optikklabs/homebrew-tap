class Optikk < Formula
  desc "Query and operate the Optikk observability stack"
  homepage "https://optikk.in"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/optikklabs/optikk/releases/download/v1.3.0/optikk_1.3.0_darwin_arm64.tar.gz"
      sha256 "3316d79895f11d7b5469d6893666c5291678efc4ca241f5e75ad267aad14b3ae"
    else
      url "https://github.com/optikklabs/optikk/releases/download/v1.3.0/optikk_1.3.0_darwin_amd64.tar.gz"
      sha256 "32cabc11f2e32fead50b118808b06a99a83253b0bb2baa4d95ba8ac14fb89615"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/optikklabs/optikk/releases/download/v1.3.0/optikk_1.3.0_linux_arm64.tar.gz"
      sha256 "5ca770433aa753becd95e9c3ba89888022c8a2788f34e1fdb733613b08e4558e"
    else
      url "https://github.com/optikklabs/optikk/releases/download/v1.3.0/optikk_1.3.0_linux_amd64.tar.gz"
      sha256 "a97cb9d85549ca085169ec46a786ba96f5558480e04270ce617cbda3e77c28fa"
    end
  end

  def install
    bin.install "optikk"
    generate_completions_from_executable(bin/"optikk", "completion")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/optikk version")
    assert_path_exists bash_completion/"optikk"
    assert_path_exists zsh_completion/"_optikk"
    assert_path_exists fish_completion/"optikk.fish"
  end
end
