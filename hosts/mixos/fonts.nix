{
  inputs,
  pkgs,
  ...
}: {
  fonts.fontconfig.enable = true;

  fonts.packages = with pkgs; [
    (pkgs.stdenv.mkDerivation {
      pname = "Maple-Mono";
      version = "git";

      src = inputs.maple-font;

      nativeBuildInputs = with pkgs.python3Packages; [
        py7zr
        fontmake
        ttfautohint-py
      ];

      buildPhase = ''
        python3 build.py --no-hinted
      '';
      installPhase = ''
        find . -name '*.ttf'    -exec install -Dt $out/share/fonts/truetype {} \;
        find . -name '*.otf'    -exec install -Dt $out/share/fonts/opentype {} \;
        find . -name '*.woff2'  -exec install -Dt $out/share/fonts/woff2 {} \;
      '';
    })

    material-symbols

    inputs.apple-fonts.packages.${pkgs.stdenv.hostPlatform.system}.sf-pro-variable
    inputs.apple-fonts.packages.${pkgs.stdenv.hostPlatform.system}.sf-compact-variable
  ];
}
