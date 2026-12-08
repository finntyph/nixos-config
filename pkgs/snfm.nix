{
  lib,
  stdenv,
  cmake,
  ninja,
  pkg-config,
  wrapGAppsHook3,
  protobuf,
  grpc,
  yaml-cpp,
  wxwidgets_3_2, # Use `wxGTK32` if you are on NixOS 25.11 or earlier
}:

stdenv.mkDerivation {
  pname = "snfm";
  version = "unstable";

  src = (import ../.tack).snfm;

  nativeBuildInputs = [
    cmake
    ninja
    pkg-config
    wrapGAppsHook3
  ];

  buildInputs = [
    protobuf
    grpc
    yaml-cpp
    wxwidgets_3_2 # Use `wxGTK32` if you are on NixOS 25.11 or earlier
  ];

  cmakeFlags = [
    "-DCMAKE_FIND_PACKAGE_PREFER_CONFIG=ON"
    "-Dprotobuf_MODULE_COMPATIBLE=ON"
  ];

  postPatch = ''
    substituteInPlace CMakeLists.txt \
      --replace-fail \
        'set ( Protobuf_USE_STATIC_LIBS ON )' \
        'set ( Protobuf_USE_STATIC_LIBS OFF )' \
      --replace-fail \
        'set(wxWidgets_LIB_DIR ''${VCPKG_INSTALLED_DIR}/''${VCPKG_TARGET_TRIPLET}/lib)' \
        '# wxWidgets_LIB_DIR vcpkg override removed for Nix' \
      --replace-fail \
        'find_package(wxWidgets REQUIRED CONFIG COMPONENTS core base)' \
        $'find_package(wxWidgets REQUIRED COMPONENTS core base)\ninclude(''${wxWidgets_USE_FILE})'
  '';

  installPhase = ''
    runHook preInstall

    install -Dm755 manage_files "$out/bin/manage_files"
    install -Dm755 send_file "$out/bin/send_file"
    install -Dm644 "$src/snfm_config_example.yaml" "$out/share/doc/snfm/snfm_config_example.yaml"
    install -Dm644 "$src/snfm_user_manual.md" "$out/share/doc/snfm/snfm_user_manual.md"

    runHook postInstall
  '';

  meta = {
    description = "Super Nintendo File Manager";
    homepage = "https://github.com/zig-for/snfm";
    license = lib.licenses.mit;
    platforms = lib.platforms.linux;
    mainProgram = "manage_files";
  };
}
