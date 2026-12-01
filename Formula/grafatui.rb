class Grafatui < Formula
  desc "A Grafana-like Terminal User Interface for Prometheus"
  homepage "https://github.com/fedexist/grafatui"
  version "0.1.19"

  if OS.mac?
    if Hardware::CPU.intel?
      url "https://github.com/fedexist/grafatui/releases/download/v0.1.19/grafatui-x86_64-apple-darwin.tar.gz"
      sha256 "4369b154779254961c373572f877bdf0cf113a8f1982d788455e9d081bcd3a29"
    elsif Hardware::CPU.arm?
      url "https://github.com/fedexist/grafatui/releases/download/v0.1.19/grafatui-aarch64-apple-darwin.tar.gz"
      sha256 "36cd165a9c1e2a025d03bb6361c7ec96951699d583dd450a29190853331cfe2c"
    end
  elsif OS.linux?
    if Hardware::CPU.intel?
      url "https://github.com/fedexist/grafatui/releases/download/v0.1.19/grafatui-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "259f8d22c7b6635c8bf7cbe6144628b79782cf9ae57b384d0380e123b9498ae8"
    elsif Hardware::CPU.arm?
      url "https://github.com/fedexist/grafatui/releases/download/v0.1.19/grafatui-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9707377029ee8519e31124207d099051ed3a237bbd475c869076d5d80552a8e8"
    end
  end

  def install
    bin.install "grafatui"
    generate_completions_from_executable(bin/"grafatui", "completions")
    
    # Generate and install man page
    system "#{bin}/grafatui", "man", ">", "grafatui.1"
    man1.install "grafatui.1"
  end

  test do
    system "#{bin}/grafatui", "--help"
  end
end
