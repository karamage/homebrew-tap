class Bloodtape < Formula
  desc "Record terminal demos as GIFs and check that they still tell the truth"
  homepage "https://github.com/karamage/bloodtape"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
    url "https://github.com/karamage/bloodtape/releases/download/v0.1.1/bloodtape-macos-arm64.tar.gz"
    sha256 "8075dca6b8e6ebf5fa41e3807aede270a361a02058a9fd9b221dfe93a23c52de"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/karamage/bloodtape/releases/download/v0.1.1/bloodtape-linux-x86_64.tar.gz"
    sha256 "47fac2140ad7cb6d6e32e3ef2596a1c77a4263492c096903e86cb475accd2146"
  end

  def install
    bin.install "bloodtape"
  end

  test do
    (testpath/"hello.tape").write <<~TAPE
      Type "echo hello"
      Enter
      Wait
    TAPE
    system bin/"bloodtape", "record", "hello.tape"
    system bin/"bloodtape", "check", "hello.tape"
  end
end
