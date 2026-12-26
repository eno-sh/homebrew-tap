class EnoWasm < Formula
  desc "Standalone WebAssembly edition of Eno.js"
  homepage "https://github.com/eno-sh/enojs"
  version "0.1.0"
  license "MIT"

  on_linux do
    on_intel do
      url "https://github.com/eno-sh/enojs/releases/download/v0.1.0/eno-0.1.0-wasm-linux-x86_64.tar.gz"
      sha256 "b8b99cc0bc4fda2352b626585f031a43492935f34618284d6a0da071514053ce"
    end
    on_arm do
      url "https://github.com/eno-sh/enojs/releases/download/v0.1.0/eno-0.1.0-wasm-linux-aarch64.tar.gz"
      sha256 "6cdfb084718418436e2bf823657c6e774b59f99a8c64cef72346e7d3d511113d"
    end
    depends_on "zstd"
  end

  on_macos do
    depends_on "icu4c@79"
    on_intel do
      url "https://github.com/eno-sh/enojs/releases/download/v0.1.0/eno-0.1.0-wasm-macos-x86_64.tar.gz"
      sha256 "cd4b404857b2e1dc847d00018b579a8b68e5fcad41e022b78845a3af25e155b3"
    end
    on_arm do
      url "https://github.com/eno-sh/enojs/releases/download/v0.1.0/eno-0.1.0-wasm-macos-aarch64.tar.gz"
      sha256 "55c418a48e02b3d2af5749bc54ae8966a243911a9f633d08340cbc777e7c93a2"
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
    # A minimal WASI command exporting a no-op _start.
    (testpath/"hello.wasm").binwrite(["0061736d0100000001040160000003020100070a01065f737461727400000a040102000b"].pack("H*"))
    system bin/"eno", testpath/"hello.wasm"
  end
end
