{
  lib,
  stdenv,
  fetchurl,
}:

let
  version = "0.1.0";

  sources = {
    aarch64-darwin = {
      platform = "macos_apple_silicon";
      hash = "sha256-YUPtfrK1vrrvpsS0j5fe3g6XZE1P3gdrYlgHbL7PxQQ=";
    };
    x86_64-darwin = {
      platform = "macos_x86_64";
      hash = "sha256-EqwkoO6hRxNNdLBgdGOI5/GYHbmWwvvrR8IfL6/ZykU=";
    };
    x86_64-linux = {
      platform = "linux_x86_64";
      hash = "sha256-QPPkP3YtvxhZcgFzmm9kW63NBe2/nqNTgFxUU6kzbP0=";
    };
    aarch64-linux = {
      platform = "linux_arm64";
      hash = "sha256-Y1w4oBKP3HfP5PIl7NLiE+JPBP5l48y6/qXKIOBB0B8=";
    };
  };

  source =
    sources.${stdenv.hostPlatform.system}
      or (throw "Unsupported system for roc tarball: ${stdenv.hostPlatform.system}");
in
stdenv.mkDerivation {
  pname = "roc";
  inherit version;

  src = fetchurl {
    url = "https://github.com/roc-lang/roc/releases/download/${version}/roc-${source.platform}-${version}.tar.gz";
    inherit (source) hash;
  };

  dontConfigure = true;
  dontBuild = true;
  dontPatchELF = true;
  dontStrip = true;

  installPhase = ''
    runHook preInstall

    mkdir -p "$out/libexec/roc" "$out/bin" "$out/share/doc/roc"
    install -m755 roc "$out/libexec/roc/roc"
    ${lib.optionalString stdenv.hostPlatform.isDarwin ''
      cp -r darwin "$out/libexec/roc/darwin"
    ''}
    install -m644 LICENSE legal_details "$out/share/doc/roc/"
    ln -s ../libexec/roc/roc "$out/bin/roc"

    runHook postInstall
  '';

  meta = {
    description = "Fast, friendly, functional programming language";
    homepage = "https://www.roc-lang.org/";
    license = lib.licenses.upl;
    mainProgram = "roc";
    platforms = builtins.attrNames sources;
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
  };
}
