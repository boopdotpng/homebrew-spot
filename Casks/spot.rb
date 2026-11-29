# spot: a small Spotify player for the terminal, with a command line and the ⌥Space launcher.
# release.sh in boopdotpng/spot sets the version and sha256 below on each release.
cask "spot" do
  version "2.3.1"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"

  url "https://github.com/boopdotpng/spot/releases/download/v#{version}/spot-#{version}.zip"
  name "spot"
  desc "Small Spotify player for the terminal, with a command-line and a launcher"
  homepage "https://github.com/boopdotpng/spot"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Spot Launcher.app"
  binary "spot"

  # After an upgrade: the launcher back if it was on, a player back (playing on if it was). After
  # a first install: the launcher opens, and adds itself to the login items.
  postflight do
    state = Pathname(Dir.tmpdir)/"spot-cask-upgrade"
    was = if state.exist? && Time.now - state.mtime < 3600
      state.read.lines.to_h { |l| l.chomp.split("=") }
    end
    state.delete if state.exist?
    if was.nil? || was["launcher"] == "true"
      system_command "/usr/bin/open", args: ["-g", "#{appdir}/Spot Launcher.app"], must_succeed: false
    end
    if was && was["player"] == "true"
      spot = "#{HOMEBREW_PREFIX}/bin/spot"
      system_command spot, args: ["start"], must_succeed: false
      system_command spot, args: ["set", "paused=no"], must_succeed: false if was["playing"] == "true"
    end
  end

  # Before the old build goes: note whether the launcher and a player were running, and stop the
  # player (its binary is about to be removed). postflight starts them again on the new build.
  uninstall_preflight do
    spot = "#{HOMEBREW_PREFIX}/bin/spot"
    state = Pathname(Dir.tmpdir)/"spot-cask-upgrade"
    launcher = system_command("/usr/bin/pgrep", args: ["-x", "SpotLauncher"], must_succeed: false).success?
    status = (system_command(spot, args: ["status"], must_succeed: false, print_stderr: false) if File.exist?(spot))
    player = status&.success? || false
    playing = player && status.stdout.start_with?("playing:")
    state.write("launcher=#{launcher}\nplayer=#{player}\nplaying=#{playing}\n")
    system_command spot, args: ["quit"], must_succeed: false, print_stderr: false if player
  end

  uninstall quit: "com.github.boopdotpng.spot.launcher"

  zap trash: [
    "~/.cache/spot",
    "~/.config/spot",
  ]

  caveats <<~EOS
    Run `spot` in a terminal to set it up: it walks you through your Spotify app and the logins.
    Spotify Premium is needed. ⌥Space opens the launcher.
  EOS
end
