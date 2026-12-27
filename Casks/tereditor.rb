cask "tereditor" do
  version "0.0.0-nightly.20261227.fa0efd7"
  sha256 "a4e2d9c9ddfe2050f83d56ed7c66c686808293161517f9cfa20a50f48f0786dd"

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
