{ pkgs, ... }:

{
  programs = {
    git = {
      enable = true;
      lfs.enable = true;
      package = pkgs.git.override { withLibsecret = true; };

      settings = {
        
	user = {
          name = "vx";
	  email = "tohongvu10a5@gmail.com";
	};

	credential.helper = "libsecret";
      
        alias = {
          ci = "commit";
	  co = "checkout";
	  s = "status";
	};

	init.defaultBranch = "main";
      };
    };
  };
}
