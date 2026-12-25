class EnoCore < Formula
  desc "Eno.js core runtime"
  homepage "https://github.com/eno-sh/enojs"
  version "0.1.0"
  license "MIT"

  on_linux do
    on_intel do
      url "https://github.com/eno-sh/enojs/releases/download/v0.1.0/eno-0.1.0-core-linux-x86_64.tar.gz"
      sha256 "bac12998aa6358285a565ac8103ef923545881b0d87d3ca536bf2b9b959e0244"
    end
    on_arm do
      url "https://github.com/eno-sh/enojs/releases/download/v0.1.0/eno-0.1.0-core-linux-aarch64.tar.gz"
      sha256 "18c559a961ad1bcc6018d9d9c78823446604023216ad2d3c3a2b9fb82d1e8ef3"
    end
    depends_on "zstd"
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
