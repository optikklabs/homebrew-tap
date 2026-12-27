class Optikk < Formula
  desc "Query and operate the Optikk observability stack"
  homepage "https://optikk.in"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/optikklabs/optikk/releases/download/v1.2.0/optikk_1.2.0_darwin_arm64.tar.gz"
      sha256 "d4fdb082c1f4282c49eb30b1482e1727688afd61ee8b4eb03c42d3288d5dbf12"
    else
      url "https://github.com/optikklabs/optikk/releases/download/v1.2.0/optikk_1.2.0_darwin_amd64.tar.gz"
      sha256 "ee3b80f0f22b59616c2e0fd5cabe518b6dee611e47edab7137e39f4266cc1005"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/optikklabs/optikk/releases/download/v1.2.0/optikk_1.2.0_linux_arm64.tar.gz"
      sha256 "89edf0c6940d7a34f644d7324a5e7b3201f21833f248f1ef123c3e4abad3638b"
    else
      url "https://github.com/optikklabs/optikk/releases/download/v1.2.0/optikk_1.2.0_linux_amd64.tar.gz"
      sha256 "577c24c4b94cec804467d99c1a341dba7159d9591bf5fe188768b2331cb29439"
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
