Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Pawn.CalcDrawOffset'
simulated function CalcDrawOffset()
{
	local @NULL Inv;

	// End:0x38
	if(__NFUN_114__(Controller, none))
	{
		return __NFUN_215__(__NFUN_276__(Inv.PlayerViewOffset, Rotation), __NFUN_213__(BaseEyeHeight, vect(0.0000000, 0.0000000, 1.0000000)));
	}
	DrawOffset = __NFUN_276__(__NFUN_213__(__NFUN_171__(__NFUN_172__(0.9000000, Controller.FovAngle), float(100)), ModifiedPlayerViewOffset(Inv)), GetViewRotation());
	// End:0x8E
	if(__NFUN_129__(IsLocallyControlled()))
	{
		__NFUN_184__(DrawOffset.Z, BaseEyeHeight);		
	}
	else
	{
		__NFUN_184__(DrawOffset.Z, EyeHeight);
		__NFUN_223__(DrawOffset, WeaponBob(Inv.BobDamping));
	}
	return DrawOffset;
	return;
}
