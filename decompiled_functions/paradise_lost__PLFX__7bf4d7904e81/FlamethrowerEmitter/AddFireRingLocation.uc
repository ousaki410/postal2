Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:754 Names Offset:64 Exports Count:603 Exports Offset:167208 Imports Count:315 Imports Offset:164446
GUID:CB346BEE48D661248F5864B94904ABA7
Generations Count:1
Performing command: 'obj decompile PLFX.FlamethrowerEmitter.AddFireRingLocation'
function AddFireRingLocation()
{
	local @NULL FireRingLocation;

	FireRingLocations.Insert(FireRingLocations.Length, 1);
	FireRingLocations[__NFUN_147__(FireRingLocations.Length, 1)] = FireRingLocation;
	return;
}
