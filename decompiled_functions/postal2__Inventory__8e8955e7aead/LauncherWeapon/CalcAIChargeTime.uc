Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.LauncherWeapon.CalcAIChargeTime'
function CalcAIChargeTime()
{
	local @NULL perc;

	perc = PersonController(Instigator.Controller);
	// End:0x5D
	if(__NFUN_130__(__NFUN_119__(perc, none), __NFUN_119__(perc.Target, none)))
	{
		// End:0x5D
		if(perc.MyPawn.bAdvancedFiring)
		{
			bSeeking = true;
		}
	}
	super.CalcAIChargeTime();
	// End:0x77
	if(bSeeking)
	{
		ChargeTime = ChargeTimeMaxAI;
	}
	return;
}
