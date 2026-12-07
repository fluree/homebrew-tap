class FlureeBeta < Formula
  desc "Command-line interface for Fluree DB (including pre-releases)"
  homepage "https://flur.ee"
  version "5.0.2"
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/fluree/db/releases/download/v5.0.2/fluree-db-cli-aarch64-apple-darwin.tar.xz"
    sha256 "19755352479d535e10cedd004df96851c14518b2f5b4c1a36f1b565543ba7229"
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/fluree/db/releases/download/v5.0.2/fluree-db-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "b55fda60b3bc713be3f28b6ac56f1a93c9ba34e7957d5c1ba86f9693245d5d89"
    end
    if Hardware::CPU.intel?
      url "https://github.com/fluree/db/releases/download/v5.0.2/fluree-db-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "7f58f4fc9d91eb7b5eafd4f8488c0c7c2605eac608b2707e77018dd166b50051"
    end
  end
  license "BUSL-1.1"
  keg_only "it installs the same commands as the stable formula"

  on_macos do
    depends_on macos: :sonoma
  end

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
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
      bin.install "fluree"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "fluree"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "fluree"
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
