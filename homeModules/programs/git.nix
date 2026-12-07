{ ... }:
{
  programs.git = {
    enable = true;
    settings.user = {
      name = "FinnTyph";
      email = "mclauzel@proton.me";
    };
  };

  programs.gh = {
    enable = true;
    gitCredentialHelper.enable = true;
  };
}
