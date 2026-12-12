Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:277 Names Offset:64 Exports Count:172 Exports Offset:41478 Imports Count:150 Imports Offset:40172
GUID:4AC039C54FC3EDD965502C841FCC49AD
Generations Count:1
Performing command: 'obj decompile PLBase.PLMover.Tick'
function Tick()
{
	local float DeltaTime;

	i = 0;
	J0x07:

	// End:0x7B [Loop If]
	if(__NFUN_150__(i, Riders.Length))
	{
		BindOffset = __NFUN_251__(i, 0, __NFUN_147__(RiderBindOffsets.Length, 1));
		BindLocation = __NFUN_215__(Location, Class'Postal2Extras.P2EMath'.static.GetOffset(Rotation, RiderBindOffsets[BindOffset]));
		Riders[i].__NFUN_267__(BindLocation);
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	return;
}
