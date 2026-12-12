Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:277 Names Offset:64 Exports Count:172 Exports Offset:41478 Imports Count:150 Imports Offset:40172
GUID:4AC039C54FC3EDD965502C841FCC49AD
Generations Count:1
Performing command: 'obj decompile PLBase.PLMover.AddRider'
function AddRider()
{
	local @NULL Rider;

	// End:0x0D
	if(__NFUN_114__(Rider, none))
	{
		return;
	}
	Riders.Insert(Riders.Length, 1);
	Riders[__NFUN_147__(Riders.Length, 1)] = Rider;
	BindOffset = __NFUN_147__(Riders.Length, 1);
	BindOffset = __NFUN_251__(BindOffset, 0, __NFUN_147__(RiderBindOffsets.Length, 1));
	BindLocation = __NFUN_215__(Location, Class'Postal2Extras.P2EMath'.static.GetOffset(Rotation, RiderBindOffsets[BindOffset]));
	return;
}
