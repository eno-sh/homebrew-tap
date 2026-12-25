class EnoCoreContainer < Formula
  desc "Eno.js runtime with the Core Container feature set"
  homepage "https://github.com/eno-sh/enojs"
  version "0.1.0"
  license "MIT"

  on_linux do
    on_intel do
      url "https://github.com/eno-sh/enojs/releases/download/v0.1.0/eno-0.1.0-core-container-linux-x86_64.tar.gz"
      sha256 "9d063b18817d37fd10717f1da4afceac20a28c2798ef1b25eb9b84415b2a517a"
    end
    on_arm do
      url "https://github.com/eno-sh/enojs/releases/download/v0.1.0/eno-0.1.0-core-container-linux-aarch64.tar.gz"
      sha256 "2345c206cba424969bacacdaa198d4b952e8c3e8d412ee2c02ae46dd667f2fdb"
    end
    depends_on "zstd"
  end

  on_macos do
    depends_on "icu4c@79"
    on_intel do
      url "https://github.com/eno-sh/enojs/releases/download/v0.1.0/eno-0.1.0-core-container-macos-x86_64.tar.gz"
      sha256 "7b1dd04870b1d8eae872bb3359bd45eff8e1a2393d1de2017337a10eb51c0094"
    end
    on_arm do
      url "https://github.com/eno-sh/enojs/releases/download/v0.1.0/eno-0.1.0-core-container-macos-aarch64.tar.gz"
      sha256 "147e25ad28e9d27ad19be512bcec8ff70c5c6d8350a52cf257a6a80b470abac8"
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
