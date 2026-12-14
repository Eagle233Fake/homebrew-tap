cask "relecture" do
  version "0.14.0"
  sha256 "eea2207ca86efec60bba00a8ac5daca9bc1dfa9fc57e85a385946329d8932de5"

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
