# crew from irfancoder/agent-tools: a self-driving lead, planner, builder and
# reviewer on a repo in agent-kit's layout, as terminals in the Herdr app.
# To release: tag agent-tools, then update url and sha256 in this tap's formulae.
class Crew < Formula
  desc "Self-driving Claude Code agent team for agent-kit projects, in the Herdr app"
  homepage "https://github.com/irfancoder/agent-tools"
  url "https://github.com/irfancoder/agent-tools/archive/refs/tags/v0.5.7.tar.gz"
  sha256 "dbc6b64488780611b061483def36d127f76636ac1f811db0f702b1c708f712b0"

  depends_on "bash" # the scripts need bash 4+; macOS has 3.2
  depends_on "coreutils"
  depends_on "gawk"
  depends_on "gh"
  depends_on "gnu-sed"
  depends_on "grep"
  depends_on "irfancoder/tools/herdr-wt"
  depends_on "jq"
  depends_on :macos
  depends_on "node@24" # agent-kit's scripts (crew env, crew preview)

  def install
    # What `crew version` prints: this formula's version, from the tag in
    # url, so a release whose VERSION file wasn't bumped still reports it right.
    (buildpath/"VERSION").atomic_write "#{version}\n"
    bash = formula_opt_bin("bash")/"bash"
    # GNU tools first on the script's PATH, as on NixOS. Opt paths, so they
    # survive upgrades of those formulae. lsof is macOS's own.
    path = %w[coreutils gawk gnu-sed grep].map { |f| formula_opt_libexec(f)/"gnubin" }
    path += %w[jq node@24 irfancoder/tools/herdr-wt].map { |f| formula_opt_bin(f) }
    system bash, "build.sh", prefix, "crew",
           "--bash", bash, "--path", path.join(":"), "--prefix", opt_prefix
  end

  def caveats
    <<~EOS
      crew runs only from a terminal in the Herdr app, and needs on this Mac:
        - the Herdr app, with this Mac added (it installs hc)
        - Claude Code (claude), signed in
        - gh, signed in: gh auth login
        - pnpm 12, for crew new and agent-kit projects
        - PostgreSQL, for agent-kit projects' databases
        - Tailscale, for crew preview and crew serve
      Then: crew new <name>, crew adopt or crew start. See crew help.
    EOS
  end

  test do
    assert_match "self-driving agent team", shell_output("#{bin}/crew help")
    assert_equal "crew v#{version}\n", shell_output("#{bin}/crew version")
  end
end
