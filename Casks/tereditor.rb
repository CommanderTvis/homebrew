cask "tereditor" do
  version "0.0.0-nightly.20261218.4b74e9d"
  sha256 "67e9be2d11c7667ecb613f7ac79b6af3145ac53e3e987c6ab5b6bfe76720de46"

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
