cask "atro" do
  version "1.2.8"
  sha256 "be2043b8d2b96ad71fcbb09b40d61de57805928c7b24b9ad750650935df0287f"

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
