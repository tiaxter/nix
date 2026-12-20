{ config, lib, pkgs, ... }: {
  programs.mise = {
    enable = true;
    # The generated nushell integration uses `from csv --no-infer`, deprecated since nushell 0.118
    # (warning at every start): it is added below without that flag.
    enableNushellIntegration = false;
    globalConfig = {
      tools = {
        node = [ "latest" ];
        bun = [ "latest" ];
      };
      settings = {
        experimental = true;
      };
    };
  };

  programs.nushell.extraConfig = ''
    use ${
      pkgs.runCommand "mise-nushell-config.nu" { } ''
        ${lib.getExe config.programs.mise.package} activate nu | sed 's/ --no-infer//' > $out
      ''
    }
  '';
}
