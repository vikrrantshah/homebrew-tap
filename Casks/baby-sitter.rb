cask "baby-sitter" do
  version "0.2.0"
  sha256 "22b9f5fab76cc58d66dd23371edf621996a4cc8b8cb9060adb3a76b9926e9427"

  url "https://github.com/vikrrantshah/baby-sitter/releases/download/v#{version}/Baby-Sitter-#{version}.dmg"
  name "Baby Sitter"
  desc "Babysits GitHub pull requests until they merge"
  homepage "https://github.com/vikrrantshah/baby-sitter"

  auto_updates true
  depends_on formula: "gh"
  depends_on :macos

  app "Baby Sitter.app"
  binary "#{appdir}/Baby Sitter.app/Contents/MacOS/baby-sitter"

  uninstall quit: "com.github.vikrrantshah.baby-sitter"

  zap trash: "~/Library/Application Support/baby-sitter"

  caveats <<~EOS
    Baby Sitter is not signed with an Apple Developer ID, so macOS blocks its
    first launch. Allow it once in System Settings > Privacy & Security.

    The app also needs a coding agent such as codex. Its Status page lists
    anything missing.
  EOS
end
