{ lib
, stdenv
, meson
, ninja
, pkg-config
, glib
}:

stdenv.mkDerivation rec {
  pname = "osu-handler-wine";
  version = "unstable-2025-08-06"; # You can replace this with a proper version if available

  src = ./.;

  nativeBuildInputs = [
    meson
    ninja
    pkg-config
  ];

  buildInputs = [
    glib
  ];

  installPhase = ''
    mkdir -p $out/bin
    cp osu-handler-wine $out/bin
  '';

  meta = with lib; {
    description = "Protocol handler for osu! using Wine";
    homepage = "https://github.com/openglfreak/osu-handler-wine";
    license = licenses.gpl3Plus;
    maintainers = with maintainers; [ ];
    platforms = platforms.linux;
  };
}
