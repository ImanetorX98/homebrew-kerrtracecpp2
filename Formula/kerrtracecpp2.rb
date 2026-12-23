class Kerrtracecpp2 < Formula
  desc "Relativistic ray tracer for Kerr black holes, white holes and wormholes"
  homepage "https://github.com/ImanetorX98/KerrTraceCpp2"
  url "https://github.com/ImanetorX98/KerrTraceCpp2/archive/refs/tags/v0.5.0.tar.gz"
  sha256 "d9a55b743f20b2a9efbd4564853568fad58902154360112a99baa07ba56a482a"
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
