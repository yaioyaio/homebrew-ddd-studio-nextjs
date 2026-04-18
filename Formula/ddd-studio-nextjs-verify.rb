class DddStudioNextjsVerify < Formula
  desc "DDD Studio NextJS architecture validator — 26 static rules + AST bridge"
  homepage "https://github.com/yaioyaio/ddd-studio-nextjs-plugin"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yaioyaio/ddd-studio-nextjs-plugin/releases/download/v#{version}/ddd-studio-nextjs-verify"
      sha256 "9dca7bd804fcd5df74d2abe4f74012816c9601b8ca923e7d634ee801a9b58c7b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/yaioyaio/ddd-studio-nextjs-plugin/releases/download/v#{version}/ddd-studio-nextjs-verify-linux"
      sha256 "e5ebf401fb272253d1d9368ad4bbab01abb03c1c8e345eb125832feb5d97a771"
    end
  end

  def install
    if OS.mac?
      bin.install "ddd-studio-nextjs-verify"
    elsif OS.linux?
      bin.install "ddd-studio-nextjs-verify-linux" => "ddd-studio-nextjs-verify"
    end
  end

  test do
    assert_match "ddd-studio-nextjs-verify", shell_output("#{bin}/ddd-studio-nextjs-verify --version")
  end
end
