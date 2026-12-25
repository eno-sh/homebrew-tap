class EnoEpic < Formula
  desc "Eno.js Epic runtime"
  homepage "https://github.com/eno-sh/enojs"
  version "0.1.0"
  license "MIT"

  on_linux do
    on_intel do
      url "https://github.com/eno-sh/enojs/releases/download/v0.1.0/eno-0.1.0-epic-linux-x86_64.tar.gz"
      sha256 "3be4b6a821a3f2ca4ff7a16fca275e41ee574fe4f6ccca86dc88d62469c72bcd"
    end
    on_arm do
      url "https://github.com/eno-sh/enojs/releases/download/v0.1.0/eno-0.1.0-epic-linux-aarch64.tar.gz"
      sha256 "01a0280f82bfe1697c0dd154be0ed132bf599712194cfc8cfe8697b25aa17bf2"
    end
    depends_on "zstd"
  end

  on_macos do
    depends_on "icu4c@79"
    on_intel do
      url "https://github.com/eno-sh/enojs/releases/download/v0.1.0/eno-0.1.0-epic-macos-x86_64.tar.gz"
      sha256 "e0d1a3dfbf541c3b377a39b28b78369c433ceda0f17c9282444ffb4a0025569a"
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
