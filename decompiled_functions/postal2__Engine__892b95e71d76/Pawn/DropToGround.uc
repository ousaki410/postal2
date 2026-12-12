Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Pawn.DropToGround'
function DropToGround()
{
	bCollideWorld = true;
	bInterpolating = false;
	// End:0x46
	if(__NFUN_151__(Health, 0))
	{
		__NFUN_262__(true, true, true);
		__NFUN_3970__(2);
		AmbientSound = none;
		// End:0x46
		if(IsHumanControlled())
		{
			Controller.__NFUN_113__(LandMovementState);
		}
	}
	return;
}
