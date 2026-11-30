# herdr-wt from irfancoder/agent-tools: makes a worktree in
# ~/.herdr/worktrees/<repo>/<branch-slug> and opens it as a space in the Herdr
# app. team and crew both run it, so it's a formula of its own.
# To release: tag agent-tools, then update url and sha256 in this tap's formulae.
class HerdrWt < Formula
  desc "Git worktrees in Herdr's layout, opened as spaces in the Herdr app"
  homepage "https://github.com/irfancoder/agent-tools"
  url "https://github.com/irfancoder/agent-tools/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "8ec16b8221d83391a1a1ee8c4fb2f6130a18440da2b9c1c7a68420e365c48898"

  depends_on "bash" # the scripts need bash 4+; macOS has 3.2
  depends_on "coreutils"
  depends_on "gnu-sed"
  depends_on "jq"
  depends_on :macos

  def install
    bash = formula_opt_bin("bash")/"bash"
    # GNU tools first on the script's PATH, as on NixOS. Opt paths, so they
    # survive upgrades of those formulae.
    path = %w[coreutils gnu-sed].map { |f| formula_opt_libexec(f)/"gnubin" }
    path << formula_opt_bin("jq")
    system bash, "build.sh", prefix, "herdr-wt",
           "--bash", bash, "--path", path.join(":"), "--prefix", opt_prefix
  end

  test do
    assert_match ".herdr/worktrees", shell_output("#{bin}/herdr-wt dir")
  end
end
