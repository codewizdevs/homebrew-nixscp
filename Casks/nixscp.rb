cask "nixscp" do
  version "1.3.6"
  sha256 "78a871ab61b48498390b19b34d794a72200500b9ae4b6586afa072ceff64bc0a"

  url "https://github.com/codewizdevs/nixscp/releases/download/v#{version}/NixSCP-#{version}-macos-universal.dmg"
  name "NixSCP"
  desc "SFTP, SCP, FTP, WebDAV and S3 client with the WinSCP interface"
  homepage "https://nixscp.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "NixSCP.app"
  binary "#{appdir}/NixSCP.app/Contents/MacOS/NixSCP", target: "nixscp"
  binary "#{appdir}/NixSCP.app/Contents/MacOS/nixscp-cli"

  zap trash: [
    "~/Library/Application Support/NixSCP",
    "~/Library/Preferences/com.nixscp.NixSCP.plist",
    "~/Library/Saved Application State/com.nixscp.NixSCP.savedState",
  ]

  caveats <<~EOS
    NixSCP is not notarized by Apple yet, so macOS blocks the first start.
    Right-click NixSCP in Applications and choose Open, then Open again, or run:
      xattr -dr com.apple.quarantine "#{appdir}/NixSCP.app"
    The nixscp and nixscp-cli commands work from the Terminal as they are.
  EOS
end
