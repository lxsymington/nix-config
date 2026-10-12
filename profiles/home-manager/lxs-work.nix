{
  homeDirectory,
  config,
  pkgs,
  ...
}: {
  programs = {
    git = {
      includes = [
        {
          condition = "gitdir:${config.home.homeDirectory}/Development/Seccl/";
          contents = {
            user = {
              email = "luke.xaviersymington@seccl.tech";
              signingkey = "D580A64AA71C62C3";
            };
            gpg = {
              program = "${pkgs.gnupg}/bin/gpg";
            };
            commit = {
              gpgSign = true;
            };
            remote = {
              origin = {
                fetch = [
                  "+refs/heads/*:refs/remotes/origin/*"
                ];
              };
            };
          };
        }
      ];
    };

    ssh = {
      settings = {
        "github.com" = {
          AddKeysToAgent = "yes";
          ForwardAgent = true;
          IdentitiesOnly = true;
          IdentityFile = "${homeDirectory}/.ssh/seccl_ed25519";
          UseKeychain = "yes";
        };
        Seccl = {
          AddKeysToAgent = "yes";
          ForwardAgent = true;
          Hostname = "github.com";
          IdentitiesOnly = true;
          IdentityFile = "${homeDirectory}/.ssh/seccl_ed25519";
          UseKeychain = "yes";
        };
        Personal = {
          AddKeysToAgent = "yes";
          ForwardAgent = true;
          Hostname = "github.com";
          IdentitiesOnly = true;
          IdentityFile = "${homeDirectory}/.ssh/personal_ed25519";
          UseKeychain = "yes";
        };
      };
    };
  };
}
