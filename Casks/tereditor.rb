cask "tereditor" do
  version "0.0.0-nightly.20261212.9f1c11f"
  sha256 "3f39d97c7306a92d82df2c2334f37dd69252de7fb7be19decf8a7fc2a282bd44"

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
