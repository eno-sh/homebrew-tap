class Eno < Formula
  desc "JavaScript, TypeScript and WebAssembly runtime"
  homepage "https://github.com/eno-sh/enojs"
  version "0.1.0"
  license "MIT"

  on_linux do
    on_intel do
      url "https://github.com/eno-sh/enojs/releases/download/v0.1.0/eno-0.1.0-go-linux-x86_64.tar.gz"
      sha256 "990a6d7c03abfb357b36049277bd91ededa459b115cda70c80d50d74ea8009eb"
    end
    on_arm do
      url "https://github.com/eno-sh/enojs/releases/download/v0.1.0/eno-0.1.0-go-linux-aarch64.tar.gz"
      sha256 "a72ed84d72436aa375294221419a76616eea8d16e063a05f8b55992c9079abb2"
    end
    depends_on "zstd"
  end

  on_macos do
    depends_on "icu4c@79"
    on_intel do
      url "https://github.com/eno-sh/enojs/releases/download/v0.1.0/eno-0.1.0-go-macos-x86_64.tar.gz"
      sha256 "5446016dbad1ca0388a77fdfae548a9ba5ff5712a61bcc7ca19d5aec560e7610"
    end
    on_arm do
      url "https://github.com/eno-sh/enojs/releases/download/v0.1.0/eno-0.1.0-epic-macos-aarch64.tar.gz"
      sha256 "43cf5780b8f2b79eeca32523adb16d7b2c6e38548080c9ad06a9d17647ffd8a4"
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
