class Kerrtracecpp2 < Formula
  desc "Relativistic ray tracer for Kerr black holes, white holes and wormholes"
  homepage "https://github.com/ImanetorX98/KerrTraceCpp2"
  url "https://github.com/ImanetorX98/KerrTraceCpp2/archive/refs/tags/v0.4.0.tar.gz"
  sha256 "339df7f8ba70f328336aa01396097a859b4b6a84efe06c72fb305e9f0b92e657"
  license "MIT"
  head "https://github.com/ImanetorX98/KerrTraceCpp2.git", branch: "main"

  depends_on "cmake" => :build

  def install
    args = %w[
      -DBUILD_TESTING=OFF
      -DKERRTRACE_NATIVE_ARCH=OFF
      -DKERRTRACE_OUT_DIR=
    ]
    # macOS: the Metal build (it falls back to the CPU where a feature needs it).
    args << "-DUSE_METAL=ON" if OS.mac?
    system "cmake", "-S", ".", "-B", "build", *args, *std_cmake_args
    system "cmake", "--build", "build"
    system "cmake", "--install", "build"
  end

  test do
    system bin/"kerr_tracer", "--custom-res", "32", "18", "--out-dir", testpath
    assert_predicate Dir[testpath/"*.png"], :any?
  end
end
