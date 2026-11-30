cask "simpletile" do
  version "0.2.0"
  sha256 "9b3357b038232863c2f26f72d2a442bb70b6ea34f4b55387ee16df106da2281f"

  url "https://github.com/BlazejNowicki/simpletile/releases/download/v#{version}/SimpleTile-#{version}.zip"
  name "SimpleTile"
  desc "Keyboard window tiling and a per-window switcher"
  homepage "https://github.com/BlazejNowicki/simpletile"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "SimpleTile.app"

  # The app is self-signed, not notarized: without this, Gatekeeper blocks the first launch.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-d", "com.apple.quarantine", "{{appdir}}/SimpleTile.app"], must_succeed: false
  end

  uninstall quit: "io.github.blazejnowicki.simpletile"
end
