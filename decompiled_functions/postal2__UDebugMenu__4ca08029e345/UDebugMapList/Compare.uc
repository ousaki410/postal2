Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:560 Names Offset:64 Exports Count:475 Exports Offset:220368 Imports Count:301 Imports Offset:217694
GUID:AADAD7E64E128855D5284181A999BED3
Generations Count:1
Performing command: 'obj decompile UDebugMenu.UDebugMapList.Compare'
function Compare()
{
	local @NULL t;

	// End:0x35
	if(__NFUN_115__(__NFUN_235__(UDebugMapList(t).MapName), __NFUN_235__(UDebugMapList(B).MapName)))
	{
		return -1;
	}
	return 1;
	return;
}
