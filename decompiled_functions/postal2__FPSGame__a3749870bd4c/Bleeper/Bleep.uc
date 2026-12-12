Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.Bleeper.Bleep'
function Bleep()
{
	local @NULL ThePawn;

	// End:0xB0
	if(__NFUN_177__(Time1, 0.0000000))
	{
		BleepPawn = ThePawn;
		BleepVolume = Volume;
		BleepRadius = Radius;
		// End:0x54
		if(__NFUN_177__(Time2, 0.0000000))
		{
			BleepTime2 = __NFUN_175__(Time2, Time1);			
		}
		else
		{
			BleepTime2 = 0.0000000;
		}
		// End:0x83
		if(__NFUN_177__(Time3, 0.0000000))
		{
			BleepTime3 = __NFUN_175__(Time3, Time2);			
		}
		else
		{
			BleepTime3 = 0.0000000;
		}
		__NFUN_280__(Time1, false);
		__NFUN_267__(BleepPawn.Location);
		bInUse = true;
	}
	return;
}
