cask "tereditor" do
  version "0.0.0-nightly.20261130.22bcefe"
  sha256 "fa12de41f04cb6973ec7f69e4682e9288a216b7067c27c3b94d57b318a1b6ae6"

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
