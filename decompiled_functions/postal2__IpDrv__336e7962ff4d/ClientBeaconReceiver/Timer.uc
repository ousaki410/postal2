Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:232 Names Offset:64 Exports Count:330 Exports Offset:49990 Imports Count:66 Imports Offset:49402
GUID:1629639943FB92EF46172DAFDB2D761A
Generations Count:1
Performing command: 'obj decompile IpDrv.ClientBeaconReceiver.Timer'
function Timer()
{
	local int i;

	j = 0;
	i = 0;
	J0x0E:

	// End:0x9C [Loop If]
	if(__NFUN_150__(i, 32))
	{
		// End:0x38
		if(__NFUN_154__(Beacons[i].Addr.Addr, 0))
		{
			// [Explicit Continue]
			goto J0x92;
		}
		// End:0x65
		if(__NFUN_179__(__NFUN_175__(Level.TimeSeconds, Beacons[i].Time), BeaconTimeout))
		{
			// [Explicit Continue]
			goto J0x92;
		}
		// End:0x8B
		if(__NFUN_155__(i, j))
		{
			Beacons[j] = Beacons[i];
		}
		__NFUN_165__(j);
		J0x92:

		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x0E;
	}
	J0x9C:

	// End:0xDC [Loop If]
	if(__NFUN_150__(j, 32))
	{
		Beacons[j].Addr.Addr = 0;
		Beacons[j].Text = "";
		__NFUN_165__(j);
		// [Loop Continue]
		goto J0x9C;
	}
	BroadcastQuery();
	return;
}
