cask "relecture" do
  version "0.15.0"
  sha256 "da60f9f9c43e24ddd66f864d8a3fda5724445a54c8ff31bc7db0c1c07b4edb24"

  url "https://github.com/Eagle233Fake/homebrew-tap/releases/download/relecture-v#{version}/Relecture-#{version}.zip"
  name "Relecture"
  desc "Pull lecture recordings and turn them into timestamped transcripts"
  homepage "https://github.com/Eagle233Fake/homebrew-tap"

  depends_on arch: :arm64
  # Local transcription runs whisper.cpp; audio goes through ffmpeg.
  depends_on formula: ["whisper-cpp", "ffmpeg"]
  depends_on macos: :ventura

  app "Relecture.app"

  # The app is signed with its own certificate but not notarized; without this Gatekeeper
  # blocks the first launch.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Relecture.app"]
  end

  zap trash: [
    "~/Library/Application Support/Relecture",
    "~/Library/Caches/io.github.eagle233fake.relecture",
    "~/Library/WebKit/io.github.eagle233fake.relecture",
  ]
end
