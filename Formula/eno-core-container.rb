class EnoCoreContainer < Formula
  desc "Eno.js runtime with the Core Container feature set"
  homepage "https://github.com/eno-sh/enojs"
  version "0.1.0"
  license "MIT"

  on_linux do
    on_intel do
      url "https://github.com/eno-sh/enojs/releases/download/v0.1.0/eno-0.1.0-core-container-linux-x86_64.tar.gz"
      sha256 "04bf30c44622a568b2f3fdd4003f4d34bde41dc785840e094f1343034cbc50ed"
    end
    on_arm do
      url "https://github.com/eno-sh/enojs/releases/download/v0.1.0/eno-0.1.0-core-container-linux-aarch64.tar.gz"
      sha256 "b14766b410271e3b62988a8f5ef0f8e2d7170800ae6f316fde129d47dad3cbd0"
    end
    depends_on "zstd"
  end

  on_macos do
    depends_on arch: :x86_64
    depends_on "icu4c@79"
    on_intel do
      url "https://github.com/eno-sh/enojs/releases/download/v0.1.0/eno-0.1.0-core-container-macos-x86_64.tar.gz"
      sha256 "a75d466d83d25ab4a43205c760c20ac8e5dfcb365e826a6d10f302693c657c67"
    end
  end

  depends_on "openssl@3"

  def install
    libexec.install "eno", "lib"
    libexec.install "ggml-backends" if File.directory?("ggml-backends")
    paths = [libexec/"lib", Formula["openssl@3"].opt_lib]
    if OS.mac?
      paths << Formula["icu4c@79"].opt_lib
      (bin/"eno-core-container").write_env_script libexec/"eno", DYLD_LIBRARY_PATH: paths.join(":")
    else
      paths << Formula["zstd"].opt_lib
      (bin/"eno-core-container").write_env_script libexec/"eno", LD_LIBRARY_PATH: paths.join(":")
    end
  end

  test do
    assert_match "core-container", shell_output("#{bin}/eno-core-container --version")
    (testpath/"hello.ts").write "const answer: number = 42; console.log(answer);"
    assert_equal "42", shell_output("#{bin}/eno-core-container run hello.ts").strip
  end
end
