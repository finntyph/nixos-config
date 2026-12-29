{ ... }:
{
  programs.chromium = {
    enable = true;
    extensions = [
      "bgnkhhnnamicmpeenaelnjfhikgbkllg" # adguard adblocker
      "gkeojjjcdcopjkbelgbcpckplegclfeg" # adguard extra
      "eimadpbcbfnmbkopoojfekhnkhdbieeh" # dark reader
      "aapbdbdomjkkjkaonfhkkikfgjllcleb" # google translate
      "ghmbeldphafepmbegfdlkpapadhbakde" # proton pass
      "jinjaccalgkegednnccohejagnlnfdag" # violentmonkey
    ];
  };
}
