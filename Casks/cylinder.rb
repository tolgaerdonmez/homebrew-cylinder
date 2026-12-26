cask "cylinder" do
  version "0.1.1"
  sha256 "7387f371abbbcd01f9c36b939a5543d6503f4a709a350b79d822be6de82c121f"

  url "https://github.com/tolgaerdonmez/cylinder/releases/download/v#{version}/Cylinder-#{version}-macos-universal.dmg"
  name "Cylinder"
  desc "Review agent access requests from the menu bar"
  homepage "https://github.com/tolgaerdonmez/cylinder"

  depends_on macos: :tahoe

  app "Cylinder.app"
end
