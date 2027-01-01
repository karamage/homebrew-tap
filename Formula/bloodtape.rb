class Bloodtape < Formula
  desc "Record terminal demos as GIFs and check that they still tell the truth"
  homepage "https://github.com/karamage/bloodtape"
  version "0.1.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
    url "https://github.com/karamage/bloodtape/releases/download/v0.1.0/bloodtape-macos-arm64.tar.gz"
    sha256 "7c904c230616e3c14a3341b02d8a72040b262f3d965fe1187c727ba72a32e890"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/karamage/bloodtape/releases/download/v0.1.0/bloodtape-linux-x86_64.tar.gz"
    sha256 "3ae21e78778ab3b7b082c07b2fba2519349102567c16cd73b8b9d83158d34c5c"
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
