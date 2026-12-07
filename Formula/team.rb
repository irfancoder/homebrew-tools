# team from irfancoder/agent-tools: a lead you hand tickets to, plus a planner,
# builder and reviewer, as terminals in the Herdr app.
# To release: tag agent-tools, then update url and sha256 in this tap's formulae.
class Team < Formula
  desc "Three Claude Code agents in the Herdr app: you lead, they build"
  homepage "https://github.com/irfancoder/agent-tools"
  url "https://github.com/irfancoder/agent-tools/archive/refs/tags/v0.5.8.tar.gz"
  sha256 "594068429c68b3ec5a277a53dca04c5e0a5acbb1782441d677e2ebf0eb7d89ae"

  depends_on "bash" # the scripts need bash 4+; macOS has 3.2
  depends_on "coreutils"
  depends_on "gh" # team opens PRs with your `gh auth login`
  depends_on "gnu-sed"
  depends_on "grep"
  depends_on "irfancoder/tools/herdr-wt"
  depends_on "jq"
  depends_on :macos

  def install
    # What `team version` prints: this formula's version, from the tag in
    # url, so a release whose VERSION file wasn't bumped still reports it right.
    (buildpath/"VERSION").atomic_write "#{version}\n"
    bash = formula_opt_bin("bash")/"bash"
    # GNU tools first on the script's PATH, as on NixOS. Opt paths, so they
    # survive upgrades of those formulae.
    path = %w[coreutils gnu-sed grep].map { |f| formula_opt_libexec(f)/"gnubin" }
    path += [formula_opt_bin("jq"), formula_opt_bin("irfancoder/tools/herdr-wt")]
    system bash, "build.sh", prefix, "team",
           "--bash", bash, "--path", path.join(":"), "--prefix", opt_prefix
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
    assert_equal "team v#{version}\n", shell_output("#{bin}/team version")
  end
end
