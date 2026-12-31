# Generado por scripts/publicar/cask.mjs de dbv-java-course: no se edita a mano.
cask "dbv-java-course" do
  version "0.1.0"
  sha256 "f3cf76e7d6ff2d834eef234064f8e30e052bc554b1a57799812482e16913e496"

  url "https://github.com/davidbuenov/dbv-java-course/releases/download/v#{version}/DBV.Java.desde.Cero_#{version}_aarch64.dmg"
  name "DBV Java desde Cero"
  desc "Interactive Java course in Spanish, with Java included"
  homepage "https://github.com/davidbuenov/dbv-java-course"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on :macos

  app "DBV Java desde Cero.app"

  zap trash: [
    "~/Library/Application Support/com.davidbuenov.dbv-java-course",
    "~/Library/Caches/com.davidbuenov.dbv-java-course",
    "~/Library/Saved Application State/com.davidbuenov.dbv-java-course.savedState",
    "~/Library/WebKit/com.davidbuenov.dbv-java-course",
  ]

  caveats <<~EOS
    DBV Java desde Cero no está firmada ni notarizada por Apple. Antes de abrirla la primera vez:
      xattr -cr "#{appdir}/DBV Java desde Cero.app"
  EOS
end
