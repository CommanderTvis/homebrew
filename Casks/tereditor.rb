cask "tereditor" do
  version "0.0.0-nightly.20261215.c50944a"
  sha256 "6cecba93cd7e205d2e1e29df1bfe3b472d3d60e9395fe50ac83b6427f9c5a74e"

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
