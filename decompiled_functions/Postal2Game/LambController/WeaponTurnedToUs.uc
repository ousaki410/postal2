Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.LambController.WeaponTurnedToUs'
function WeaponTurnedToUs()
{
	local @NULL GunPointer;

	// End:0x16
	if(__NFUN_114__(GunPointer.Controller, none))
	{
		return false;
	}
	dotcheck = __NFUN_219__(__NFUN_226__(__NFUN_216__(Other.Location, GunPointer.Location)), Vector(GunPointer.Rotation));
	// End:0x78
	if(__NFUN_177__(dotcheck, -0.7000000))
	{
		return GunPointer.Controller.__NFUN_514__(Other);
	}
	return false;
	return;
}
