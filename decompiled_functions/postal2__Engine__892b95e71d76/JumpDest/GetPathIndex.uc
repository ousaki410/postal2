Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.JumpDest.GetPathIndex'
function GetPathIndex()
{
	local @NULL Path;

	// End:0x0D
	if(__NFUN_114__(Path, none))
	{
		return 0;
	}
	i = 0;
	J0x14:

	// End:0x45 [Loop If]
	if(__NFUN_150__(i, 4))
	{
		// End:0x3B
		if(__NFUN_114__(UpstreamPaths[i], Path))
		{
			return i;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x14;
	}
	return 0;
	return;
}
