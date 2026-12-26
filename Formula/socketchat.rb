class Socketchat < Formula
  desc "Encrypted group chat with a server you run yourself"
  homepage "https://socketchat.org"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/sachio222/socketchat/releases/download/v0.7.0/socketchat-aarch64-apple-darwin.tar.xz"
      sha256 "8e4cb21b137d61e80b90dff3dac00cfb240b6d167c92ca4e3dd9e138b2cfe438"
    end
    if Hardware::CPU.intel?
      url "https://github.com/sachio222/socketchat/releases/download/v0.7.0/socketchat-x86_64-apple-darwin.tar.xz"
      sha256 "e152d90e0763453b52f3a7541564d54cd3019517b327860e283ce254b3092c2f"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/sachio222/socketchat/releases/download/v0.7.0/socketchat-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "3a1a9f38cfe40cd28459a0ab405ae1126e353ac85fccdcb8fb68d32cf88b707f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/sachio222/socketchat/releases/download/v0.7.0/socketchat-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "c0d868ad65a3a389d225935d9ed4ec844d7b6427b529f32d5a3f28b675ad6b3b"
    end
  end
  license any_of: ["MIT", "Apache-2.0"]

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
      bin.install "socketchat"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "socketchat"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "socketchat"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "socketchat"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end

  test do
    assert_match "socketchat #{version}", shell_output("#{bin}/socketchat --version")
  end
end
