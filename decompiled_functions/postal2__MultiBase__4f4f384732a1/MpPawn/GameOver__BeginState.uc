Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.MpPawn.GameOver.BeginState'
simulated function BeginState()
{
	local @NULL UseLoc;

	bCanClimbLadders = false;
	// End:0x2C
	if(__NFUN_119__(P2Weapon(Weapon), none))
	{
		P2Weapon(Weapon).ForceEndFire();
	}
	// End:0x5B
	if(__NFUN_151__(Health, 0))
	{
		__NFUN_3970__(0);
		StopAnimating();
		Velocity = vect(0.0000000, 0.0000000, 0.0000000);
		Timer();
	}
	return;
}
