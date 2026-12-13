{ ... }:

{
  imports = [
    # Profiles
    ## Core
    ./profiles/core/soRyu.nix
    ## Suites
    ./profiles/suites/oozoraRyu.nix
    ./profiles/suites/shinRyu.nix
  ];
}
