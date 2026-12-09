{ lib, pkgs }:
let
  pname = "ytm-rs";
  version = "0.4.1";

  runtimeLibs = with pkgs; [
    fontconfig
    libayatana-appindicator
    libglvnd
    libx11
    libxcursor
    libxi
    libxkbcommon
    libxrandr
    libxrender
    vulkan-loader
    wayland
  ];
in
pkgs.stdenv.mkDerivation {
  inherit pname version;

  src = pkgs.fetchurl {
    url = "https://github.com/grapedjuice/ytm-rs/releases/download/v${version}/ytm-rs-${version}-linux-x86_64.tar.gz";
    hash = "sha256-XqhVMXx/VLEo/ENe4xLPkTXew1FqwXETylRWINCSSjE=";
  };

  nativeBuildInputs = with pkgs; [
    autoPatchelfHook
    wrapGAppsHook3
  ];

  buildInputs = with pkgs; [
    alsa-lib
    cairo
    dbus
    gdk-pixbuf
    glib
    glib-networking
    gsettings-desktop-schemas
    gtk3
    libsoup_3
    stdenv.cc.cc.lib
    webkitgtk_4_1
  ];

  dontBuild = true;

  installPhase = ''
    runHook preInstall

    install -Dm755 ytm-rs "$out/bin/ytm-rs"
    install -Dm644 ytm-rs.desktop "$out/share/applications/ytm-rs.desktop"
    install -Dm644 ytm-rs.png "$out/share/icons/hicolor/256x256/apps/ytm-rs.png"
    install -Dm644 -t "$out/share/licenses/ytm-rs" LICENSE LICENSE-openssl.txt

    runHook postInstall
  '';

  preFixup = ''
    # The renderer and system tray load their libraries at runtime; song recognition uses parec.
    gappsWrapperArgs+=(
      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath runtimeLibs}"
      --suffix PATH : "${lib.makeBinPath [ pkgs.pulseaudio ]}"
    )
  '';

  meta = {
    description = "Native YouTube Music client";
    homepage = "https://github.com/grapedjuice/ytm-rs";
    license = lib.licenses.gpl3Only;
    platforms = [ "x86_64-linux" ];
    mainProgram = "ytm-rs";
  };
}
