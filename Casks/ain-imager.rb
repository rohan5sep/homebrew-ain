cask "ain-imager" do
  version "3.2-0-skymap1"
  sha256 "a48e6fc937d2325302d4246650eb1b0e9aa8cd5e138b8f246e3239afef9449da"

  url "https://github.com/rohan5sep/indigo_imager/releases/download/#{version}/AinImager-#{version}-arm64.dmg"
  name "Ain INDIGO Imager"
  desc "Astrophotography imaging client for the INDIGO framework"
  homepage "https://github.com/rohan5sep/indigo_imager"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "ain_imager.app"
  app "ain_viewer.app"
  app "ain_platesolver.app"

  caveats <<~EOS
    These apps are ad-hoc signed and not notarized by Apple, so macOS blocks
    the first launch. Open each app once, then allow it in
    System Settings > Privacy & Security > "Open Anyway", or clear the
    quarantine flag yourself:
      xattr -dr com.apple.quarantine #{appdir}/ain_imager.app #{appdir}/ain_viewer.app #{appdir}/ain_platesolver.app
  EOS
end
