Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1144 Names Offset:64 Exports Count:1301 Exports Offset:263546 Imports Count:594 Imports Offset:258245
GUID:F920C55D48D6FE3516F41C9FF715B4F8
Generations Count:1
Performing command: 'obj decompile People.AWCatController.ThrowPrecious'
function ThrowPrecious()
{
	local @NULL usev;

	// End:0x26
	if(__NFUN_130__(__NFUN_119__(PreciousLimb, none), PreciousLimb.bDeleteMe))
	{
		PreciousLimb = none;
	}
	// End:0xBD
	if(__NFUN_119__(PreciousLimb, none))
	{
		PreciousLimb.DropFromCat(CatPawn(MyPawn));
		usev = __NFUN_252__();
		// End:0x7B
		if(__NFUN_176__(usev.Z, float(0)))
		{
			usev.Z = __NFUN_169__(usev.Z);
		}
		usev = __NFUN_213__(float(10000), usev);
		__NFUN_184__(usev.Z, float(10000));
		PreciousLimb.GiveMomentum(usev);
		PreciousLimb = none;
	}
	return;
}
