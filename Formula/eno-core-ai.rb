class EnoCoreAi < Formula
  desc "Eno.js runtime with the Core AI feature set"
  homepage "https://github.com/eno-sh/enojs"
  version "0.1.0"
  license "MIT"

  on_linux do
    on_intel do
      url "https://github.com/eno-sh/enojs/releases/download/v0.1.0/eno-0.1.0-core-ai-linux-x86_64.tar.gz"
      sha256 "06ae30f9acb7d8be5d6100a0c7241929ce441274584ca0fa1dca489c467c81df"
    end
    on_arm do
      url "https://github.com/eno-sh/enojs/releases/download/v0.1.0/eno-0.1.0-core-ai-linux-aarch64.tar.gz"
      sha256 "32650b8d1fa666c331d86dc730c960a2864a657fcc256a566eb1a0dd8f8f2c0b"
    end
    depends_on "zstd"
    depends_on "gcc" # libgomp.so.1 for OpenMP
  end

  on_macos do
    depends_on "icu4c@79"
    on_intel do
      url "https://github.com/eno-sh/enojs/releases/download/v0.1.0/eno-0.1.0-core-ai-macos-x86_64.tar.gz"
      sha256 "b34f700f09b15c5b30c441392cea94b507fba3f19a2cb1c15b36ba2512e0afdc"
    end
    on_arm do
      url "https://github.com/eno-sh/enojs/releases/download/v0.1.0/eno-0.1.0-core-ai-macos-aarch64.tar.gz"
      sha256 "bc5e1ed77d94247a13b5f9be66dd7c32a2664efed9a4e1bc2a6481b6e3057387"
    end
  end

  depends_on "openssl@3"

  def install
    libexec.install "eno", "lib"
    libexec.install "ggml-backends" if File.directory?("ggml-backends")
    paths = [libexec/"lib", Formula["openssl@3"].opt_lib]
    if OS.mac?
      paths << Formula["icu4c@79"].opt_lib
      (bin/"eno").write_env_script libexec/"eno", DYLD_LIBRARY_PATH: paths.join(":")
    else
      paths << Formula["zstd"].opt_lib
      (bin/"eno").write_env_script libexec/"eno", LD_LIBRARY_PATH: paths.join(":")
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/eno --version")
    (testpath/"hello.ts").write "const answer: number = 42; console.log(answer);"
    assert_equal "42", shell_output("#{bin}/eno run hello.ts").strip
  end
end
