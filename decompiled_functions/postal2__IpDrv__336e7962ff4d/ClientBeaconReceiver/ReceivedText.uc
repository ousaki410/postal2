Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:232 Names Offset:64 Exports Count:330 Exports Offset:49990 Imports Count:66 Imports Offset:49402
GUID:1629639943FB92EF46172DAFDB2D761A
Generations Count:1
Performing command: 'obj decompile IpDrv.ClientBeaconReceiver.ReceivedText'
event ReceivedText()
{
	local @NULL Addr;

	N = __NFUN_125__(BeaconProduct);
	Product = __NFUN_128__(Text, __NFUN_146__(N, 1));
	// End:0x3A
	if(__NFUN_129__(__NFUN_124__(Product, __NFUN_112__(BeaconProduct, " "))))
	{
		return;
	}
	Text = __NFUN_127__(Text, __NFUN_146__(N, 1));
	Addr.Port = int(Text);
	i = 0;
	J0x68:

	// End:0x9E [Loop If]
	if(__NFUN_150__(i, 32))
	{
		// End:0x94
		if(Beacons[i].Addr == Addr)
		{
			// [Explicit Break]
			goto J0x9E;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x68;
	}
	J0x9E:

	// End:0xE5
	if(__NFUN_154__(i, 32))
	{
		i = 0;
		J0xB1:

		// End:0xE5 [Loop If]
		if(__NFUN_150__(i, 32))
		{
			// End:0xDB
			if(__NFUN_154__(Beacons[i].Addr.Addr, 0))
			{
				// [Explicit Break]
				goto J0xE5;
			}
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0xB1;
		}
	}
	J0xE5:

	// End:0xF3
	if(__NFUN_154__(i, 32))
	{
		return;
	}
	Beacons[i].Addr = Addr;
	Beacons[i].Time = Level.TimeSeconds;
	Beacons[i].Text = __NFUN_127__(Text, __NFUN_146__(__NFUN_126__(Text, " "), 1));
	return;
}
