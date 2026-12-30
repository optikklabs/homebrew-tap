class Optikk < Formula
  desc "Query and operate the Optikk observability stack"
  homepage "https://optikk.in"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/optikklabs/optikk/releases/download/v2.0.0/optikk_2.0.0_darwin_arm64.tar.gz"
      sha256 "dc7779d449e928aef825a928be03462641ec173ecc5438f0fca81cd932eaa83b"
    else
      url "https://github.com/optikklabs/optikk/releases/download/v2.0.0/optikk_2.0.0_darwin_amd64.tar.gz"
      sha256 "b8f2c34dc8f6cb058a21153045d5599d7a5274f6330cdd313df4694a0cf47dde"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/optikklabs/optikk/releases/download/v2.0.0/optikk_2.0.0_linux_arm64.tar.gz"
      sha256 "10ed129cfb691dc7d13be0607b917ac99f6783f11ee08633cc65fce456c15506"
    else
      url "https://github.com/optikklabs/optikk/releases/download/v2.0.0/optikk_2.0.0_linux_amd64.tar.gz"
      sha256 "0096ed74ee273d446104226a72fa43fe927c2438cff42eed9d50c37bcd33fc92"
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
