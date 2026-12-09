{ ... }:

{
  programs.git = {
    enable = true;
    config = {
      user.name  = "almostvoidcrusade";
      user.email = "15714077+almostvoidcrusade@users.noreply.github.com";
      init.defaultBranch = "main";
      pull.rebase = true;
      credential."https://github.com".helper = "!gh auth git-credential";
    };
  };
}
