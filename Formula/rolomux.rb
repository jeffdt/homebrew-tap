class Rolomux < Formula
  desc "Fast tmux session picker with pinned sessions and a window tree"
  homepage "https://github.com/jeffdt/rolomux"
  url "https://github.com/jeffdt/rolomux/releases/download/v0.64.0/rolomux-aarch64-apple-darwin"
  sha256 "27f947062d973d6ab53495d5b51e773bbe611b164358ff5fdc34998f10f1ccfa"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "rolomux-aarch64-apple-darwin" => "rolomux"
  end

  def caveats
    <<~EOS
      Add a keybind to your ~/.tmux.conf, e.g.:
        bind s display-popup -E -B -w 84 -h 60% "exec rolomux"

      Then reload tmux and press prefix + s.

      Upgrading to 0.63.0: the "Default mode" setting is gone. If rolomux used
      to open in Search or Agents for you, add --search or --agents to your
      bind, e.g. "exec rolomux --search". "Start in focus mode" is gone too;
      rolomux now opens in the focus state you last left it (toggle with F).
    EOS
  end

  test do
    assert_match "rolomux #{version}", shell_output("#{bin}/rolomux --version")
  end
end
