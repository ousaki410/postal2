Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:754 Names Offset:64 Exports Count:603 Exports Offset:167208 Imports Count:315 Imports Offset:164446
GUID:CB346BEE48D661248F5864B94904ABA7
Generations Count:1
Performing command: 'obj decompile PLFX.FlamethrowerEmitter.IsValidFireRingLocation'
function IsValidFireRingLocation()
{
	local @NULL FireRingLocation;

	i = 0;
	J0x07:

	// End:0x41 [Loop If]
	if(__NFUN_150__(i, FireRingLocations.Length))
	{
		// End:0x37
		if(__NFUN_178__(__NFUN_225__(__NFUN_216__(FireRingLocation, FireRingLocations[i])), FireRingMinDistance))
		{
			return false;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	return true;
	return;
}
