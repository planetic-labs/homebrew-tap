cask "plupo" do
  version "0.2.2"
  sha256 "bf122a1d6c3cb90de1a9a0b55367ec38f98d8563da7c5182735fc59576887fd0"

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
