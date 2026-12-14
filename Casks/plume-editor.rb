cask "plume-editor" do
  version "1.0.9"
  sha256 "94de0eef3d2925f5940542aa972ba321aa209677a2281806739145aeee4a10d7"

  url "https://github.com/stringer07/homebrew-plume/releases/download/v#{version}/Plume-#{version}.zip"
  name "Plume"
  desc "Native text editor with SSH workspaces"
  homepage "https://github.com/stringer07/homebrew-plume"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :tahoe

  app "Plume.app"

  uninstall quit: "com.aurelian.Plume"

  zap script: "stop-jupyter-host.sh",
      trash:  [
        "~/.plume/bin",
        "~/.plume/run",
        "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.aurelian.plume.sfl*",
        "~/Library/Application Support/com.aurelian.Plume",
        "~/Library/Caches/com.aurelian.Plume",
        "~/Library/HTTPStorages/com.aurelian.Plume",
        "~/Library/HTTPStorages/com.aurelian.Plume.binarycookies",
        "~/Library/Preferences/ByHost/com.aurelian.Plume.*.plist",
        "~/Library/Preferences/com.aurelian.Plume.plist",
        "~/Library/Saved Application State/com.aurelian.Plume.savedState",
        "~/Library/WebKit/com.aurelian.Plume",
      ],
      rmdir:  "~/.plume"
end
