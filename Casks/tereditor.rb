cask "tereditor" do
  version "0.0.0-nightly.20261208.6cd2bf5"
  sha256 "7fd6fb7ecfa93f847192a2651a665535db50ffefcf8058b5beb1c8e68966bd30"

  url "https://github.com/CommanderTvis/tereditor/releases/download/nightly/tereditor-nightly.dmg"
  name "tereditor"
  desc "Worktree workbench for Claude Code and Codex, nightly"
  homepage "https://github.com/CommanderTvis/tereditor"

  depends_on arch: :arm64

  app "tereditor.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/tereditor.app"]
  end
end
