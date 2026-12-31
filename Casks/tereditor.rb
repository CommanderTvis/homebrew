cask "tereditor" do
  version "0.0.0-nightly.20261231.004c13b"
  sha256 "ad76a6afe8b2dee29fe96c5d7b1ede5b6ba7367a779b60e0a92a3152b0ea613d"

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
