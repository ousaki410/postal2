Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.MapScreen.FindMapPointPos'
function FindMapPointPos()
{
	local @NULL mp;

	i = 0;
	J0x07:

	// End:0x55 [Loop If]
	if(__NFUN_150__(i, MapPositions.Length))
	{
		// End:0x4B
		if(__NFUN_254__(MapPositions[i].UniqueTag, mp.Tag))
		{
			return MapPositions[i].pos;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	__NFUN_232__(__NFUN_112__("MapScreen.FindMapPointPos(): Can't find position for MapPoint with tag ", string(mp.Tag)));
	return Bad;
	return;
}
