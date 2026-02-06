{
  lib,
  stdenv,
  fetchzip,
  makeWrapper,
  jre,
  gsettings-desktop-schemas,
  gtk3,
  glib,
}:

stdenv.mkDerivation rec {
  pname = "tapaal";
  version = "4.0.3";

  src = fetchzip {
    url = "https://download.tapaal.net/tapaal/tapaal-4.0/tapaal-${version}-linux64.zip";
    sha256 = "sha256-ltx7YB8qQNL04bUGz0QTjgeoMsEmL1TbZoG26vHZImQ=";
  };

  nativeBuildInputs = [ makeWrapper ];

  installPhase = ''
    runHook preInstall

    mkdir -p $out/bin $out/lib $out/share/${pname}

    # Native verifiers
    install -m755 bin/* $out/bin/

    # Java libs
    cp -r lib/* $out/lib/

    # Docs
    install -m644 LICENSE.txt README.txt $out/share/${pname}/

    # Replace upstream launcher with wrapped one
    makeWrapper ${jre}/bin/java $out/bin/tapaal \
      --add-flags "-cp \"$out/lib/*\" \"TAPAAL\"" \
      --prefix XDG_DATA_DIRS : "${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}" \
      --prefix XDG_DATA_DIRS : "${gtk3}/share/gsettings-schemas/${gtk3.name}" \
      --prefix GIO_EXTRA_MODULES : "${glib.out}/lib/gio/modules"

    runHook postInstall
  '';

  meta = with lib; {
    description = "Timed-Arc Petri Net Analyzer";
    homepage = "https://tapaal.net/";
    license = licenses.gpl3Only;
    platforms = platforms.linux;
    mainProgram = "tapaal";
  };
}
