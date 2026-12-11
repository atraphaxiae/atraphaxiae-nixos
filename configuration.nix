{ pkgs, ... }:

{
	system.stateVersion = "26.05";

	imports = [ ./hardware-configuration.nix ];

	boot = {
		kernelModules = [ "ntsync" ];
		loader = {
			systemd-boot.enable = true;
			efi.canTouchEfiVariables = true;
		};
		supportedFilesystems = [ "zfs" ];
		zfs = {
			forceImportRoot = false;
			devNodes = "/dev/disk/by-id";
		};
	};

	nix.settings.experimental-features = [ "nix-command" "flakes" ];

	networking = {
		hostId = "b68ce5d9";
		hostName = "atraphaxiae-nixos";
		nameservers = [ "1.1.1.1" "1.0.0.1" ];
		networkmanager = {
			enable = true;
			dns = "none";
		};
	};

	hardware = {
		bluetooth.enable = true;
		graphics.enable32Bit = true;
	};

	time.timeZone = "Asia/Manila";

	i18n.defaultLocale = "en_US.UTF-8";

	users = {
		mutableUsers = false;

		users.atraphaxiae = {
			isNormalUser = true;
			description = "Nile Jocson";
			extraGroups = [ "networkmanager" "wheel" ];
			hashedPassword = "$y$j9T$ofWpoudVA47LLAOa9BNNT.$BUljqw.db6ubQq79Weym9vyH/kDC6sPMq3OYAxs7EY5";
		};
	};

	nixpkgs.config.allowUnfree = true;
	environment.systemPackages = with pkgs; [
		brightnessctl
		clang
		clang-tools
		cmake
		gcc
		lxsession
		tree
	];

	security.polkit.enable = true;

	xdg.portal = {
		enable = true;
		extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
		config.common.default = "gtk";
	};

	services = {
		logind.settings.Login = {
			HandleLidSwitch = "ignore";
		};
		libinput.touchpad = {
			tapping = false;
			disableWhileTyping = true;
		};
		displayManager.ly.enable = true;
		flatpak.enable = true;
		gvfs.enable = true;
		openssh.enable = true;
		pipewire = {
			enable = true;
			pulse.enable = true;
		};
		xserver = {
			enable = true;
			displayManager.startx.enable = true;
			xkb.layout = "us";
		};
		zfs = {
			autoScrub.enable = true;
			trim.enable = true;
		};
	};

	programs = {
		nm-applet.enable = true;
		dconf.enable = true;
		gnupg.agent.enable = true;
		nh = {
			enable = true;
			clean = {
				enable = true;
				extraArgs = "--keep-since 7d --keep 10";
			};
			flake = "/home/atraphaxiae/Projects/repo/atraphaxiae/atraphaxiae-nixos";
		};
		steam = {
			enable = true;
			extraCompatPackages = [ pkgs.proton-ge-bin pkgs.dwproton-bin ];
		};
		thunar.enable = true;
		tmux.enable = true;
		vim.enable = true;
	};

	nix.settings = {
		substituters = [
			"https://ezkea.cachix.org"
			"https://unmojang.cachix.org"
		];
		trusted-public-keys = [
			"ezkea.cachix.org-1:ioBmUbJTZIKsHmWWXPe1FSFbeVe+afhfgqgTSNd34eI="
			"unmojang.cachix.org-1:OfHnbBNduZ6Smx9oNbLFbYyvOWSoxb2uPcnXPj4EDQY="
		];
	};
}
