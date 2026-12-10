class Togi < Formula
  desc "Polyglot formatter and linter for data science projects: R, Python, Quarto/Markdown, and SQL behind one stable interface"
  homepage "https://github.com/StanfordHPDS/togi"
  version "0.1.4"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/StanfordHPDS/togi/releases/download/v0.1.4/togi-aarch64-apple-darwin.tar.gz"
      sha256 "df8a9a0f9ff2dde5b143602e85194883f4b9695b2e02a60977df7ae31d894355"
    end
    if Hardware::CPU.intel?
      url "https://github.com/StanfordHPDS/togi/releases/download/v0.1.4/togi-x86_64-apple-darwin.tar.gz"
      sha256 "b4a0afee4b594b83378254a8ad771f00288103dee75fcd678403c2c7355aa9bd"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/StanfordHPDS/togi/releases/download/v0.1.4/togi-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a3bb48a42dd65993b71a2d32cd1be2912ff1148ef2b0a73a9a854b01f869fa15"
    end
    if Hardware::CPU.intel?
      url "https://github.com/StanfordHPDS/togi/releases/download/v0.1.4/togi-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "06ed5e7ac19f69fa046eb9a7ec7f663e4610dfd4895816281ed1d76a32e24d91"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":               {},
    "aarch64-unknown-linux-gnu":          {},
    "aarch64-unknown-linux-musl-dynamic": {},
    "aarch64-unknown-linux-musl-static":  {},
    "x86_64-apple-darwin":                {},
    "x86_64-pc-windows-gnu":              {},
    "x86_64-unknown-linux-gnu":           {},
    "x86_64-unknown-linux-musl-dynamic":  {},
    "x86_64-unknown-linux-musl-static":   {},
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
      bin.install "togi"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "togi"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "togi"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "togi"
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
