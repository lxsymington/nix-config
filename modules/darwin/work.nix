{...}: {
  environment = {
    systemPackages = [];
  };

  # bootstrap home manager using system config
  hm = import ../home-manager/work.nix;

  homebrew = {
    taps = [
      "datadog-labs/pack"
    ];
    brews = [
      "datadog-labs/pack/pup"
    ];
  };
}
