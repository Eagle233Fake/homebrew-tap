cask "relecture" do
  version "0.5.0"
  sha256 "8f4eab334b189181e19cdc4b1b86b3c8264cb180128851bf7c2612e21712c407"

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
