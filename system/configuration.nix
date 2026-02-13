# ./module/Configuration.nix
{
	imports = [
		./hardware-configuration.nix
	];
  		
	time.timeZone = "Asia/Jakarta";
	
	i18n.defaultLocale = "en_US.UTF-8";
	console = {
		font = "Lat2-Terminus16";
		keyMap = "us";
	};
		
	programs.git.enable = true;
	programs.direnv.enable = true;
	security.rtkit.enable = true;
	system.stateVersion = "25.05";
	nixpkgs.config.allowUnfree = true;
}

