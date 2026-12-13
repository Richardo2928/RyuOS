{ lib, ... }:{
  options.ryu.palette = lib.mkOption {
    type = lib.types.attrsOf lib.types.str;
    default = import ./gruvedGreenTheme.nix;
  };
}
