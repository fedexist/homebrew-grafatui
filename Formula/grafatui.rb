class Grafatui < Formula
  desc "A Grafana-like Terminal User Interface for Prometheus"
  homepage "https://github.com/fedexist/grafatui"
  version "0.1.20"

  if OS.mac?
    if Hardware::CPU.intel?
      url "https://github.com/fedexist/grafatui/releases/download/v0.1.20/grafatui-x86_64-apple-darwin.tar.gz"
      sha256 "878f1e7687bd56e37c189952dadf5a91c80c3c65bbfa1ea4e5b88c2450f9fdfb"
    elsif Hardware::CPU.arm?
      url "https://github.com/fedexist/grafatui/releases/download/v0.1.20/grafatui-aarch64-apple-darwin.tar.gz"
      sha256 "faccaaa9ae306dc450f48d68eceab7290a600cd92f0df22cba289899be9bb65f"
    end
  elsif OS.linux?
    if Hardware::CPU.intel?
      url "https://github.com/fedexist/grafatui/releases/download/v0.1.20/grafatui-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2e4559b0bb35156597d1fe6a97102d193bf6671072580dbc6fd3a04a148a5f8f"
    elsif Hardware::CPU.arm?
      url "https://github.com/fedexist/grafatui/releases/download/v0.1.20/grafatui-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6127af77095bb22909a386c1fcf716cc62e957325a3a41294d3ec1fb1ea8aff2"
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
