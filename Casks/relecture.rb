cask "relecture" do
  version "0.13.3"
  sha256 "0ed2d10009f9a7c8b99a6b9e1d86c89b2d5a239d42a1a1571f563fee6f49f151"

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
