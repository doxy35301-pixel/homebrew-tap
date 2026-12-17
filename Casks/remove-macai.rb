cask "remove-macai" do
  version "1.4.0-fork.2"
  sha256 "d49e1bef4ed105fad44586734d0fbedd2bfbec4b40d936b021acdc7e0d4538bf"

  url "https://github.com/doxy35301-pixel/RemoveMacAI-free-pro/releases/download/v#{version}/RemoveMacAI-#{version}-arm64.zip"
  name "RemoveMacAI"
  desc "Turn off Apple Intelligence and delete its models (Pro unlocked)"
  homepage "https://github.com/doxy35301-pixel/RemoveMacAI-free-pro"

  livecheck do
    url :url
    strategy :github_latest
    regex(/^v?(\d+(?:\.\d+)*(?:-fork\.\d+)?)$/i)
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "RemoveMacAI.app"
  binary "#{appdir}/RemoveMacAI.app/Contents/MacOS/RemoveMacAI", target: "removemacai"

  uninstall quit: "io.github.omlahore.removemacai.app"

  zap trash: "~/Library/Application Support/RemoveMacAI"

  caveats <<~EOS
    RemoveMacAI is ad-hoc signed and not notarized. If macOS blocks the first launch,
    open System Settings > Privacy & Security and click Open Anyway.

    Full Disk Access is needed for the personal knowledge graph check. After installing
    or upgrading, toggle RemoveMacAI off and on in System Settings > Privacy & Security
    > Full Disk Access because the ad-hoc signature changes with each build.
  EOS
end
