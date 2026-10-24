class CharcoalDict < Formula
  desc "A command line dictionary"
  homepage "https://github.com/LighghtEeloo/charcoal"
  version "0.3.3"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/LighghtEeloo/charcoal/releases/download/v0.3.3/charcoal-dict-aarch64-apple-darwin.tar.xz"
      sha256 "f5609b8dfdd9a211da52caf7327f2523cb0171dfa57a920ac6b2d1717842682d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/LighghtEeloo/charcoal/releases/download/v0.3.3/charcoal-dict-x86_64-apple-darwin.tar.xz"
      sha256 "2b6b2efaeb66f7a94811ade2042337be997a7e0fd4696834727be2f62f60e06f"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/LighghtEeloo/charcoal/releases/download/v0.3.3/charcoal-dict-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "c8372276c5c43c50f3c53ca8b85aaaeee013325f5e2b519b7ba33811081bed5e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/LighghtEeloo/charcoal/releases/download/v0.3.3/charcoal-dict-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "dba035148c1c83ac9d2ab5fb0bbe7349dd3b6347b10a8c5d92f0145143270074"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
    "x86_64-pc-windows-gnu":     {},
    "x86_64-unknown-linux-gnu":  {},
  }.freeze

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "charcoal"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "charcoal"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "charcoal"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "charcoal"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
