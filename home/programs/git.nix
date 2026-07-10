{ config, ... }:

let
  pigeon = import ../DONTreadme.nix;
in
{
  programs.git = {
    enable = true;

    settings = {
      user = {
        userName = pigeon.git.userName;
        userEmail = pigeon.git.userEmail;
      };

      init.defaultBranch = "main";
      pull.rebase = false;
    };
  };
}

#	IMPORTANT
#	Make a file /nixos/home/DONTreadme.nix
#	Paste this in it \/\/\/
#
#	{
#	  git = {
#	    userName = "<Your_username>";
#	    userEmail = "<Your_email>";
#	  };
#	}
#
#	Where <Your_username> is your git username
#
#	And <Your_email> is youu git email account

