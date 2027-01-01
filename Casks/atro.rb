cask "atro" do
  version "1.2.24"
  sha256 "14b9d261e9c8a76223fe8168761cbf4c2131c043f9cf1836ba3a72e9524c0cd6"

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
