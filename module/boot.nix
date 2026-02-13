{ pkgs, ... }:

{
	boot = {
		plymouth = {
			enable = true;
			theme = "Bloodrage"; # spinner, breeze, fade-in, nixos, solar, 
			themePackages = [ pkgs.Bloodrage-plymouth ];
			extraConfig = "";
			logo = pkgs.fetchurl {
				url = "https://raw.githubusercontent.com/Melkor333/nixos-boot/refs/heads/main/src/evil-nixos.png";
				sha256 = "sha256-U/NgApBDrc40Q5VZkq4iuzEdOuR6Ne5QvpHbxJjg+iU=";
			};
		};
		consoleLogLevel = 0; # set level log kernel (0=sepi, 7=verbose)
		initrd.verbose = false; # matikan output initrd
		kernelParams = [
			"quiet"
			"splash"
			"rd.systemd.show_status=0"
			"udev.log_level=3" ];
	};

  boot.loader.timeout = 2;
	boot.loader.systemd-boot.enable = true;
	boot.loader.systemd-boot.configurationLimit = 3;
	boot.loader.efi.canTouchEfiVariables = true;
	boot.initrd.kernelModules = [
		"i915" # intel
#		"amdgpu" # amd
#		"nvidia-drm.modeset=1" # nvidia
	];
}
