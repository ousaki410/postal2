Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowList.FindEntry'
function FindEntry()
{
	local int Index;

	L = Next;
	i = 0;
	J0x12:

	// End:0x4C [Loop If]
	if(__NFUN_150__(i, Index))
	{
		L = L.Next;
		// End:0x42
		if(__NFUN_114__(L, none))
		{
			return none;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x12;
	}
	return L;
	return;
}
