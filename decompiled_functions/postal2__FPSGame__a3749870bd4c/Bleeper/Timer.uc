Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.Bleeper.Timer'
event Timer()
{
	// End:0x1C
	if(__NFUN_119__(BleepPawn, none))
	{
		__NFUN_267__(BleepPawn.Location);
	}
	__NFUN_264__(BleepSounds[BleepIndex], 5, BleepVolume, false, BleepRadius, 1.0000000);
	__NFUN_165__(BleepIndex);
	// End:0x5A
	if(__NFUN_154__(BleepIndex, BleepSounds.Length))
	{
		BleepIndex = 0;
	}
	// End:0x80
	if(__NFUN_177__(BleepTime2, 0.0000000))
	{
		__NFUN_280__(BleepTime2, false);
		BleepTime2 = 0.0000000;		
	}
	else
	{
		// End:0xA6
		if(__NFUN_177__(BleepTime3, 0.0000000))
		{
			__NFUN_280__(BleepTime3, false);
			BleepTime3 = 0.0000000;			
		}
		else
		{
			bInUse = false;
		}
	}
	return;
}
