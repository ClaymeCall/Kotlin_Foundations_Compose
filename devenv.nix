{
  pkgs,
  lib,
  config,
  inputs,
  ...
}:

{
  packages = [ pkgs.git ];

  # Kotlin/JVM (build.gradle.kts uses jvmToolchain(17))
  languages.java = {
    enable = true;
    jdk.package = pkgs.jdk17;
    gradle.enable = true;
  };
  languages.kotlin.enable = true;

  enterShell = ''
    java -version
    gradle --version | head -n 5
  '';

  # Android Studio / Android SDK (Days 4-5) are installed outside devenv.
}
