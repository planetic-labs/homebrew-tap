cask "plupo" do
  version "0.2.1"
  sha256 "d688431d70b249cf24e36de0ec5e592f16fab87f1cdce7221758dcb89e06231e"

  url "https://github.com/planetic-labs/plupo/releases/download/v#{version}/Plupo-universal.dmg"
  name "Plupo"
  desc "Drag-and-drop shelf for files, links, text, and images"
  homepage "https://planetic-labs.github.io/plupo/"

  auto_updates true
  depends_on macos: :sonoma

  app "Plupo.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/Plupo.app"],
        writable_paths: ["Plupo.app"],
        writable_base:  :appdir
  end
end
