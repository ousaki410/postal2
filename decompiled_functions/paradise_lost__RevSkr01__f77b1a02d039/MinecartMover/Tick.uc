Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:229 Names Offset:64 Exports Count:111 Exports Offset:21970 Imports Count:92 Imports Offset:21161
GUID:D0390EC149925878BD90B2ADAE8E6858
Generations Count:1
Performing command: 'obj decompile RevSkr01.MinecartMover.Tick'
function Tick()
{
	local float DeltaTime;

	i = 0;
	J0x07:

	// End:0xAB [Loop If]
	if(__NFUN_150__(i, Riders.Length))
	{
		BindOffset = __NFUN_251__(i, 0, __NFUN_147__(RiderBindOffsets.Length, 1));
		BindLocation = __NFUN_215__(Location, Class'Postal2Extras.P2EMath'.static.GetOffset(Rotation, RiderBindOffsets[BindOffset]));
		Riders[i].__NFUN_267__(BindLocation);
		Riders[i].__NFUN_298__(self);
		// End:0xA1
		if(fixPhys)
		{
			Riders[i].__NFUN_3970__(0);
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	return;
}
