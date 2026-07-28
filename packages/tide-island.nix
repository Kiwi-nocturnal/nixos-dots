{ lib
, stdenv
, cmake
, pkg-config
, python3
, qt6
, systemd
, udev
, dbus
, quickshell
, makeWrapper
, inputs
}:

stdenv.mkDerivation {
  pname = "tide-island";
  version = "1.0.24";

  src = inputs.tide-island;

  nativeBuildInputs = [
    cmake
    pkg-config
    qt6.wrapQtAppsHook
    makeWrapper
  ];

  buildInputs = [
    python3

    qt6.qtbase
    qt6.qtdeclarative
    qt6.qttools

    systemd
    udev
    dbus
  ];

  postPatch = ''
    # Fix Tide Island launcher trying to use /usr/bin/quickshell
    substituteInPlace tide-island-launcher \
      --replace-fail "/usr/bin/quickshell" "${quickshell}/bin/quickshell"

    # Fix Python path for wallpaper scanning and wallpaper applying
    substituteInPlace qml/island/WallpaperPickerLayer.qml \
      --replace-fail '"python3", "-c"' '"${python3}/bin/python3", "-c"'
  '';

  postInstall = ''
    # Make the IslandBackend QML module discoverable
    wrapProgram $out/bin/tide-island \
      --set QML2_IMPORT_PATH "$out/lib/qt6/qml"

    # Fix config app desktop entry
    substituteInPlace $out/share/applications/tide-island-config.desktop \
      --replace-fail "/usr/bin/tide-island-config-app" "$out/bin/tide-island-config-app"

    # Convenience command for Tide Island IPC
    cat > $out/bin/tide-ipc <<EOF
#!${stdenv.shell}
exec ${quickshell}/bin/quickshell ipc --any-display -p $out/share/tide-island "\$@"
EOF

    chmod +x $out/bin/tide-ipc
  '';

  cmakeFlags = [
    "-DTIDE_ISLAND_WITH_NIRI=OFF"
  ];

  meta = {
    description = "Dynamic Island-style shell for Linux";
    homepage = "https://github.com/enhaoswen/Tide-island";
    license = lib.licenses.mit;
    platforms = lib.platforms.linux;
  };
}
