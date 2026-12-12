Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Weapon.SPH'
exec function SPH()
{
	local int ValX;

	// End:0x0D
	if(__NFUN_114__(Instigator, none))
	{
		return;
	}
	PlayerOwner = PlayerController(Instigator.Controller);
	// End:0xAB
	if(__NFUN_180__(FOV, 0.0000000))
	{
		__NFUN_231__("Client tried to set FOV as zero.");
		PlayerOwner.ClientMessage("FOV cannot be zero!");
		PlayerOwner.ClientMessage("Call like SPH 1 0 -10 80.00");
		return;
	}
	offset.X = float(ValX);
	offset.Y = float(ValY);
	offset.Z = float(ValZ);
	AspectRatio = 0.0000000;
	self.DisplayFOV = FOV;
	self.PlayerViewOffset = offset;
	__NFUN_231__(__NFUN_112__("Weapon position values for ", ItemName));
	__NFUN_231__(__NFUN_112__("FOV:     ", string(DisplayFOV)));
	__NFUN_231__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__("Offset: (", string(PlayerViewOffset.X)), ","), string(PlayerViewOffset.Y)), ","), string(PlayerViewOffset.Z)), ")"));
	PlayerOwner.ClientMessage(__NFUN_112__("Weapon position set for ", ItemName));
	PlayerOwner.ClientMessage(__NFUN_112__("FOV:     ", string(DisplayFOV)));
	PlayerOwner.ClientMessage(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__("Offset: (", string(PlayerViewOffset.X)), ","), string(PlayerViewOffset.Y)), ","), string(PlayerViewOffset.Z)), ")"));
	bOverrideAutoFOV = true;
	return;
}
