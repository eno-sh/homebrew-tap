class EnoCoreAi < Formula
  desc "Eno.js runtime with the Core AI feature set"
  homepage "https://github.com/eno-sh/enojs"
  version "0.1.0"
  license "MIT"

  on_linux do
    on_intel do
      url "https://github.com/eno-sh/enojs/releases/download/v0.1.0/eno-0.1.0-core-ai-linux-x86_64.tar.gz"
      sha256 "30cc666514918f10c4b7f44f624ec88fe0b065ee53ac438d72890ad7bbb66c75"
    end
    on_arm do
      url "https://github.com/eno-sh/enojs/releases/download/v0.1.0/eno-0.1.0-core-ai-linux-aarch64.tar.gz"
      sha256 "c19bc62c123319fec2267418ff31dc53f1141e5fe16a233313c54194caf435af"
    end
    depends_on "gcc" # libgomp.so.1 for OpenMP
    depends_on "zstd"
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
      (bin/"eno-core-ai").write_env_script libexec/"eno", DYLD_LIBRARY_PATH: paths.join(":")
    else
      paths << Formula["zstd"].opt_lib
      paths << (Formula["gcc"].opt_lib/"gcc/current")
      (bin/"eno-core-ai").write_env_script libexec/"eno", LD_LIBRARY_PATH: paths.join(":")
    end
  end

  test do
    assert_match "core-ai", shell_output("#{bin}/eno-core-ai --version")
    (testpath/"hello.ts").write "const answer: number = 42; console.log(answer);"
    assert_equal "42", shell_output("#{bin}/eno-core-ai run hello.ts").strip
  end
end
