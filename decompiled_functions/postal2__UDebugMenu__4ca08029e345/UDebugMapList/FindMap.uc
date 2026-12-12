Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:560 Names Offset:64 Exports Count:475 Exports Offset:220368 Imports Count:301 Imports Offset:217694
GUID:AADAD7E64E128855D5284181A999BED3
Generations Count:1
Performing command: 'obj decompile UDebugMenu.UDebugMapList.FindMap'
function FindMap()
{
	local string FindMapName;

	i = UDebugMapList(Next);
	J0x10:

	// End:0x55 [Loop If]
	if(__NFUN_119__(i, none))
	{
		// End:0x39
		if(__NFUN_124__(i.MapName, FindMapName))
		{
			return i;
		}
		i = UDebugMapList(i.Next);
		// [Loop Continue]
		goto J0x10;
	}
	return none;
	return;
}
