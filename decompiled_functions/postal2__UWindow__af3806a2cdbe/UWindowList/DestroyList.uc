Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowList.DestroyList'
function DestroyList()
{
	local @NULL L;

	L = Next;
	InternalCount = 0;
	// End:0x2E
	if(__NFUN_119__(Sentinel, none))
	{
		Sentinel.bItemOrderChanged = true;
	}
	J0x2E:

	// End:0x6A [Loop If]
	if(__NFUN_119__(L, none))
	{
		temp = L.Next;
		L.DestroyListItem();
		L = temp;
		// [Loop Continue]
		goto J0x2E;
	}
	DestroyListItem();
	return;
}
