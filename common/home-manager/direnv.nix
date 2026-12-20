{
  # Enable direnv and configure it
  programs.direnv = {
    enable = true;
    enableZshIntegration = true;
    enableNushellIntegration = true;
    # Load .env file automatically without looking for a .envrc file.
    # No whitelist: every .envrc/.env must be approved once with `direnv allow`,
    # so a cloned repository cannot run code just by entering its folder.
    config.global.load_dotenv = true;
  };
}
