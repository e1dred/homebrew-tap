class Weatherpin < Formula
  desc "Pin any place to GNOME Weather by typing its name"
  homepage "https://github.com/e1dred/weatherpin"
  url "https://github.com/e1dred/weatherpin/archive/refs/tags/v0.3.0.tar.gz"
  sha256 "44b0890036c86ef51d96d7739aaf803e2c8339400f8aa9fb7adbbb1c078f99a5"
  license "0BSD"

  depends_on "jq"
  depends_on :linux

  def install
    bin.install "weatherpin"
  end

  def caveats
    <<~EOS
      weatherpin needs GNOME Weather (native or Flatpak) and your system's
      gsettings. Run `weatherpin --check` to verify.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/weatherpin --version")
  end
end
