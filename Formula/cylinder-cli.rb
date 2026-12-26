class CylinderCli < Formula
  desc "Scoped keys, secrets and permissions for AI agents"
  homepage "https://github.com/tolgaerdonmez/cylinder"
  license any_of: ["Apache-2.0", "MIT"]

  depends_on "git"
  depends_on "sops"

  on_macos do
    on_arm do
      url "https://github.com/tolgaerdonmez/cylinder/releases/download/v0.1.1/cylinder-cli-0.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "120bf807e2904cc11311ecf70304aa518f81ae7a576de340eb820766cb2c59b4"
    end
    on_intel do
      url "https://github.com/tolgaerdonmez/cylinder/releases/download/v0.1.1/cylinder-cli-0.1.1-x86_64-apple-darwin.tar.gz"
      sha256 "348b67834e7067523d66807b06df1dcfb738a9c68bd6fbeb1d4d5868b87cc38d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tolgaerdonmez/cylinder/releases/download/v0.1.1/cylinder-cli-0.1.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "83f6f90dc1482cf035d237c065701a3bd04b1b5d837e596db753349ed28fc349"
    end
    on_intel do
      url "https://github.com/tolgaerdonmez/cylinder/releases/download/v0.1.1/cylinder-cli-0.1.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cb507d52a3c0450f9fc12d0d154b5b1c757d8ed76305ea6217a10cb4d8dadf64"
    end
  end

  def install
    bin.install "cy", "cy-priv", "cy-hub"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cy --version")
    assert_match "serve", shell_output("#{bin}/cy-hub --help")
  end
end
