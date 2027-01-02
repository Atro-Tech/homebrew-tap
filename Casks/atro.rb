cask "atro" do
  version "1.2.25"
  sha256 "adf390022e3508f0f863acdf22a03edc102653591d8b127b6b2dc3f213550521"

  url "https://updates.atro.com/download/#{version}/Atro-Device-Security-#{version}.pkg"
  name "Atro Device Security"
  desc "Checks the security settings on a Mac and fixes what is wrong"
  homepage "https://atro.com/"

  livecheck do
    url "https://updates.atro.com/download/latest.json"
    strategy :json do |json|
      json.dig("mac-installer", "version")
    end
  end

  # Atro updates itself, so Homebrew leaves an installed copy alone.
  auto_updates true
  depends_on macos: ">= :ventura"

  pkg "Atro-Device-Security-#{version}.pkg"

  # Atro's own uninstaller removes the helper, the managed mode profile and the app.
  uninstall script:  {
              executable: "/Applications/Atro Device Security.app/Contents/Resources/uninstall.sh",
              args:       [ENV.fetch("USER", "")],
              sudo:       true,
            },
            pkgutil: "com.atro.device.pkg"
end
