cask "tereditor" do
  version "0.0.0-nightly.20261214.c50944a"
  sha256 "ec30ff3f0509ebc36cc1980b8b1bd00b6e151d3c9c9cc950f5ae1a3c429bf79c"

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
