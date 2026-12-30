cask "fastcut" do
  version "2.0.0"
  sha256 "443583b2494373ac1b7b08186a946821436fb71e3c65bd891f82bd65479a56cc"

  url "https://github.com/7757/FastCut/releases/download/v#{version}/FastCut-#{version}-macOS.zip"
  name "FastCut"
  desc "Lightweight clipboard-history manager for macOS"
  homepage "https://github.com/7757/FastCut"

  app "FastCut.app"

  caveats <<~EOS
    FastCut is self-signed (not notarized). If macOS blocks the first launch,
    right-click FastCut in /Applications and choose Open, or install with:
      brew install --cask --no-quarantine 7757/fastcut/fastcut
  EOS

  zap trash: [
    "~/Library/Application Support/FastCut",
    "~/Library/Preferences/com.fastcut.clipboard.plist",
  ]
end
