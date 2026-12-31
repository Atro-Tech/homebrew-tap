cask "atro" do
  version "1.2.17"
  sha256 "f041669408b2c59b12804ac53eef5a6ec357ff34c9c04411c594469e9fd1abdc"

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
