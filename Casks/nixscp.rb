cask "nixscp" do
  version "1.3.5"
  sha256 "82da6d0a7b30cd9acb26f29fa65f8b33173dfedbdd509c393f95c29c525661cb"

  url "https://github.com/codewizdevs/nixscp/releases/download/v#{version}/NixSCP-#{version}-macos-universal.dmg"
  name "NixSCP"
  desc "SFTP, SCP, FTP, WebDAV and S3 client with the WinSCP interface"
  homepage "https://nixscp.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :monterey"

  app "NixSCP.app"
  binary "#{appdir}/NixSCP.app/Contents/MacOS/NixSCP", target: "nixscp"
  binary "#{appdir}/NixSCP.app/Contents/MacOS/nixscp-cli"

  zap trash: [
    "~/Library/Application Support/NixSCP",
    "~/Library/Preferences/com.nixscp.NixSCP.plist",
    "~/Library/Saved Application State/com.nixscp.NixSCP.savedState",
  ]

  caveats <<~EOS
    NixSCP is not notarized by Apple yet, so macOS blocks the first start unless
    the app was installed with:
      brew install --cask --no-quarantine nixscp
    Otherwise right-click NixSCP in Applications and choose Open, then Open again,
    or run: xattr -dr com.apple.quarantine "#{appdir}/NixSCP.app"
  EOS
end
