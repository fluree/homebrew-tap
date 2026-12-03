class FlureeBeta < Formula
  desc "Command-line interface for Fluree DB (including pre-releases)"
  homepage "https://flur.ee"
  version "5.0.1"
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/fluree/db/releases/download/v5.0.1/fluree-db-cli-aarch64-apple-darwin.tar.xz"
    sha256 "3da1204fb62c3e77660967b46c3693de2afa43456a53f76b06e4f0f49da6dd81"
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/fluree/db/releases/download/v5.0.1/fluree-db-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "d86167396b87dc7f40cec981e3938a115f9ea3cce56939a22e6e9972542b1caa"
    end
    if Hardware::CPU.intel?
      url "https://github.com/fluree/db/releases/download/v5.0.1/fluree-db-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "9457422c15ef1b5e4c000a93751b864cd81ebc67a1dcf334f05ac74a2939cbf9"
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
