# Canopy — https://canopyide.dev
#
# Casks pin an exact version + sha256 (Homebrew's integrity model), so this
# file must be bumped for every release. The URLs use the versioned artifact
# names, not the releases/latest aliases — a cask pointing at "latest" would
# break its own checksum the moment a new release ships.
cask "canopy" do
  version "0.1.0"

  on_arm do
    sha256 "6969e4c66d4636c4dc81c3ba62df1a689428d2584095dbb26f7a31b186991235"
    url "https://github.com/FluidWorksApp/canopy-ide/releases/download/v#{version}/Canopy_#{version}_aarch64.dmg",
        verified: "github.com/FluidWorksApp/canopy-ide/"
  end
  on_intel do
    sha256 "6bc86b2dbe4ff2e5e46194dbfb80c804a226b828dc6f250f2a24b7292e11ad19"
    url "https://github.com/FluidWorksApp/canopy-ide/releases/download/v#{version}/Canopy_#{version}_x64.dmg",
        verified: "github.com/FluidWorksApp/canopy-ide/"
  end

  name "Canopy"
  desc "Local-first, memory-light IDE for driving code with agents"
  homepage "https://canopyide.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  # The app updates itself in place (Tauri updater), so brew shouldn't nag
  # about outdated versions it didn't install.
  auto_updates true
  depends_on macos: ">= :catalina"

  app "Canopy.app"

  zap trash: [
    "~/.canopy",
  ]
end
