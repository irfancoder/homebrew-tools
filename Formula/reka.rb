# reka from irfancoder/agent-tools: one ux agent, as a terminal in the Herdr
# app. You agree a UX plan, lock a concept on impeccable's decision page,
# approve a standalone prototype, and get a .design/ handoff to build from.
# To release: tag agent-tools, then run bin/update-agent-tools.
class Reka < Formula
  desc "Claude Code agents that settle a UI design before anyone codes it"
  homepage "https://github.com/irfancoder/agent-tools"
  url "https://github.com/irfancoder/agent-tools/archive/refs/tags/v0.6.2.tar.gz"
  sha256 "1fe3d2218aad40797fda8ac87762c0f852324cd19159c8360301ad2a63214de9"

  depends_on "bash" # the scripts need bash 4+; macOS has 3.2
  depends_on "coreutils"
  depends_on "gh" # ux opens the design/<id> PR with your `gh auth login`
  depends_on "gnu-sed"
  depends_on "grep"
  depends_on "irfancoder/tools/herdr-wt"
  depends_on "jq"
  depends_on :macos

  def install
    # What `reka version` prints: this formula's version, from the tag in
    # url, so a release whose VERSION file wasn't bumped still reports it right.
    (buildpath/"VERSION").atomic_write "#{version}\n"
    bash = formula_opt_bin("bash")/"bash"
    # GNU tools first on the script's PATH, as on NixOS. Opt paths, so they
    # survive upgrades of those formulae. lsof is macOS's own.
    path = %w[coreutils gnu-sed grep].map { |f| formula_opt_libexec(f)/"gnubin" }
    path += %w[jq gh irfancoder/tools/herdr-wt].map { |f| formula_opt_bin(f) }
    system bash, "build.sh", prefix, "reka",
           "--bash", bash, "--path", path.join(":"), "--prefix", opt_prefix
  end

  def caveats
    <<~EOS
      reka runs only from a terminal in the Herdr app, and needs on this Mac:
        - the Herdr app, with this Mac added (it installs hc)
        - Claude Code (claude), signed in
        - gh, signed in: gh auth login
        - the impeccable skill, at the version reka was tested with:
          reka impeccable use tested   (needs Node's npx)
      Then, in a repo: reka start
    EOS
  end

  test do
    assert_match "a UX plan, rival concepts", shell_output("#{bin}/reka help")
    assert_equal "reka v#{version}\n", shell_output("#{bin}/reka version")
  end
end
