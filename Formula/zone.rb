class Zone < Formula
  desc "macOS focus sessions that keep selected apps open and close the rest"
  homepage "https://github.com/linares222/zone-focus-app"
  url "https://github.com/linares222/zone-focus-app.git", branch: "main"
  version "0.1.0"
  license "MIT"

  depends_on xcode: ["16.0", :build]

  def install
    ENV["CONFIGURATION"] = "release"
    ENV["MARKETING_VERSION"] = version.to_s
    ENV["BUILD_NUMBER"] = "1"
    system "./scripts/build-app.sh"

    prefix.install "dist/Zone.app"
    (bin/"zone").write <<~SH
      #!/bin/bash
      open "#{opt_prefix}/Zone.app"
    SH
  end

  test do
    assert_path_exists prefix/"Zone.app/Contents/MacOS/Zone"
    system "codesign", "--verify", "--deep", "--strict", prefix/"Zone.app"
  end
end
