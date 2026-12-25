class Kd < Formula
  desc "Crystal-clear command-line dictionary for Chinese and English"
  homepage "https://github.com/Karmenzind/kd"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Karmenzind/kd/releases/download/v#{version}/kd_macos_arm64"
      sha256 "a71c27e0775b3601cd309911471f579f6947ab4ed9b88b39a404ef88832bace2"
    end
    on_intel do
      url "https://github.com/Karmenzind/kd/releases/download/v#{version}/kd_macos_amd64"
      sha256 "34d001312de7d2c08fd8b0b91c98f7ac1b2836f30bdb4fd44b21aed381692aa5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Karmenzind/kd/releases/download/v#{version}/kd_linux_arm64"
      sha256 "2aade31f6b2f6d441c816d4071ad914b7529706e463e2d9fc4be3ef56c7d110d"
    end
    on_intel do
      url "https://github.com/Karmenzind/kd/releases/download/v#{version}/kd_linux_amd64"
      sha256 "4117ae296de00461151972b1d882f7e1c8420cc46f3b96fcc225d76ebb67e664"
    end
  end

  def install
    bin.install Dir["kd_*"].first => "kd"
    # The release asset is a bare binary, downloaded without the execute bit.
    chmod 0755, bin/"kd"
    generate_completions_from_executable(bin/"kd", "--completion", shells: [:bash, :zsh, :fish])
  end

  def caveats
    <<~EOS
      Upgrade kd with `brew upgrade kd`, not with `kd --update`, which would
      replace the file Homebrew manages.
    EOS
  end

  test do
    assert_match "kd version v#{version}", shell_output("#{bin}/kd --version")
  end
end
