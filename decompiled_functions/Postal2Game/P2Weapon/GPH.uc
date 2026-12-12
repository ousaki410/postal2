Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Weapon.GPH'
exec function GPH()
{
	local @NULL PlayerOwner;

	// End:0x0D
	if(__NFUN_114__(Instigator, none))
	{
		return;
	}
	PlayerOwner = PlayerController(Instigator.Controller);
	__NFUN_231__(__NFUN_112__("Weapon position values for ", ItemName));
	__NFUN_231__(__NFUN_112__("FOV:     ", string(DisplayFOV)));
	__NFUN_231__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__("Offset: (", string(PlayerViewOffset.X)), ","), string(PlayerViewOffset.Y)), ","), string(PlayerViewOffset.Z)), ")"));
	PlayerOwner.ClientMessage(__NFUN_112__("Weapon position values for ", ItemName));
	PlayerOwner.ClientMessage(__NFUN_112__("FOV:     ", string(DisplayFOV)));
	PlayerOwner.ClientMessage(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__("Offset: (", string(PlayerViewOffset.X)), ","), string(PlayerViewOffset.Y)), ","), string(PlayerViewOffset.Z)), ")"));
	return;
}
