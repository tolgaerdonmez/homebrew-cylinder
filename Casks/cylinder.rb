cask "cylinder" do
  version "0.1.0"
  sha256 "0e51dfe8af7aeebe3b4894810fc70c7c10ca41c821e11e9890012be65ada91f0"

  url "https://github.com/tolgaerdonmez/cylinder/releases/download/v#{version}/Cylinder-#{version}-macos-universal.zip"
  name "Cylinder"
  desc "Review agent access requests from the menu bar"
  homepage "https://github.com/tolgaerdonmez/cylinder"

  depends_on macos: :tahoe

  app "Cylinder.app"
end
