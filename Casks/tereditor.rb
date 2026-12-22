cask "tereditor" do
  version "0.0.0-nightly.20261222.77871cc"
  sha256 "ba3ff8bd5266dc6c4c7707b10203467ab3ea6bf435a2dbdb2cf8db4ce222312e"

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
