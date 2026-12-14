cask "ain-imager" do
  version "3.2-0-skymap3"
  sha256 "c7e068c55512112b92a79c64f54e6c1ef8e2d6d45755eb4c3468f1ca2a5811f7"

  url "https://github.com/rohan5sep/ain-apt/releases/download/#{version}/AinImager-#{version}-arm64.dmg"
  name "Ain INDIGO Imager"
  desc "Astrophotography imaging client for the INDIGO framework"
  homepage "https://github.com/rohan5sep/indigo_imager"

  depends_on arch: :arm64
  depends_on macos: :golden_gate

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
