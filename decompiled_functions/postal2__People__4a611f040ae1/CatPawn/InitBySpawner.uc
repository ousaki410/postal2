Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1144 Names Offset:64 Exports Count:1301 Exports Offset:263546 Imports Count:594 Imports Offset:258245
GUID:F920C55D48D6FE3516F41C9FF715B4F8
Generations Count:1
Performing command: 'obj decompile People.CatPawn.InitBySpawner'
function InitBySpawner()
{
	local @NULL initsp;

	super(FPSPawn).InitBySpawner(initsp);
	newsp = AWBasePawnSpawner(initsp);
	// End:0x82
	if(__NFUN_119__(newsp, none))
	{
		// End:0x54
		if(__NFUN_181__(newsp.InitAttackFreq, float(-1)))
		{
			AttackFreq = newsp.InitAttackFreq;
		}
		// End:0x82
		if(__NFUN_181__(newsp.InitDervishTimeMax, float(-1)))
		{
			DervishTimeMax = newsp.InitDervishTimeMax;
		}
	}
	return;
}
