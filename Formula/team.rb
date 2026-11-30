# team (and herdr-wt, which it runs) from irfancoder/agent-tools. crew isn't
# packaged for Homebrew on purpose. To release: tag agent-tools, then update
# url and sha256 here.
class Team < Formula
  desc "Four Claude Code agents in the Herdr app: you lead, they build"
  homepage "https://github.com/irfancoder/agent-tools"
  url "https://github.com/irfancoder/agent-tools/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "8addbdb098455b814d9cfff68623e7879bffd378d9657bb7f42f474852d02e14"

  depends_on "bash" # the scripts need bash 4+; macOS has 3.2
  depends_on "coreutils"
  depends_on "gh" # team opens PRs with your `gh auth login`
  depends_on "gnu-sed"
  depends_on "grep"
  depends_on "jq"
  depends_on :macos

  def install
    bash = Formula["bash"].opt_bin/"bash"
    # GNU tools first on the scripts' PATH, as on NixOS. Opt paths, so they
    # survive upgrades of those formulae.
    path = %w[coreutils gnu-sed grep].map { |f| Formula[f].opt_libexec/"gnubin" }
    path << Formula["jq"].opt_bin
    system bash, "build.sh", prefix, "herdr-wt", "team",
           "--bash", bash,
           "--path", path.join(":"),
           "--share", opt_share/"agent-tools"
  end

  def caveats
    <<~EOS
      team runs only from a terminal in the Herdr app, and needs on this Mac:
        - the Herdr app, with this Mac added (it installs hc)
        - Claude Code (claude), signed in
        - gh, signed in: gh auth login
      Then, in a repo: team start
    EOS
  end

  test do
    assert_match "you lead, they build", shell_output("#{bin}/team help")
    assert_match ".herdr/worktrees", shell_output("#{bin}/herdr-wt dir")
  end
end
