cask "relecture" do
  version "0.11.6"
  sha256 "171eef3bb16a75a93ceba8b54ad9da27ccff9306c00d5691b99ff4620d2ce126"

  url "https://github.com/Eagle233Fake/homebrew-tap/releases/download/relecture-v#{version}/Relecture-#{version}.zip"
  name "Relecture"
  desc "Pull lecture recordings and turn them into timestamped transcripts"
  homepage "https://github.com/Eagle233Fake/homebrew-tap"

  depends_on arch: :arm64
  # Local transcription runs whisper.cpp; audio goes through ffmpeg.
  depends_on formula: ["whisper-cpp", "ffmpeg"]
  depends_on macos: :ventura

  app "Relecture.app"

  # The app is ad-hoc signed, not notarized; without this Gatekeeper blocks the first launch.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Relecture.app"]
  end

  zap trash: [
    "~/Library/Application Support/Relecture",
    "~/Library/Caches/io.github.eagle233fake.relecture",
    "~/Library/WebKit/io.github.eagle233fake.relecture",
  ]
end
