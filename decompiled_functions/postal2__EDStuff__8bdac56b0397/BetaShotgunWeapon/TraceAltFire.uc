Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1085 Names Offset:64 Exports Count:894 Exports Offset:237732 Imports Count:572 Imports Offset:232696
GUID:EC04B16243ABCA68E944C0B3A072CC0F
Generations Count:1
Performing command: 'obj decompile EDStuff.BetaShotgunWeapon.TraceAltFire'
simulated function TraceAltFire()
{
	local float Accuracy;

	i = 0;
	J0x07:

	// End:0x35 [Loop If]
	if(__NFUN_150__(i, AltShotCountMaxForNotify))
	{
		TraceFire(TraceAccuracy, 0.0000000, 0.0000000);
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	return;
}
