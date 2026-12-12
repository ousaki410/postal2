Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.FPSPawn.AddHealth'
function AddHealth()
{
	local float NewHealth;

	fpscont = FPSPlayer(Controller);
	// End:0x31
	if(__NFUN_119__(fpscont, none))
	{
		fpscont.NotifyGotHealth(int(NewHealth));
	}
	// End:0x84
	if(__NFUN_176__(float(Health), HealthMax))
	{
		__NFUN_161__(Health, int(NewHealth));
		// End:0x82
		if(__NFUN_177__(float(Health), HealthMax))
		{
			LeftOver = __NFUN_175__(float(Health), HealthMax);
			Health = int(HealthMax);
		}
		return true;
	}
	return false;
	return;
}
