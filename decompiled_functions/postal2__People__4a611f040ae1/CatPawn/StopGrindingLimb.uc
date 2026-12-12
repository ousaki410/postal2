Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1144 Names Offset:64 Exports Count:1301 Exports Offset:263546 Imports Count:594 Imports Offset:258245
GUID:F920C55D48D6FE3516F41C9FF715B4F8
Generations Count:1
Performing command: 'obj decompile People.CatPawn.StopGrindingLimb'
function StopGrindingLimb()
{
	StopBloodMist();
	StopGrindBlood();
	// End:0x35
	if(__NFUN_130__(__NFUN_129__(bDeleteMe), __NFUN_151__(Health, 0)))
	{
		StartDust();
		AmbientSound = DervishMoveSound;
	}
	return;
}
