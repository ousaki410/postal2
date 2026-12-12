Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowList.AppendListCopy'
function AppendListCopy()
{
	local @NULL L;

	// End:0x0D
	if(__NFUN_114__(L, none))
	{
		return;
	}
	L = L.Next;
	J0x21:

	// End:0x5C [Loop If]
	if(__NFUN_119__(L, none))
	{
		CopyExistingListItem(L.Class, L);
		L = L.Next;
		// [Loop Continue]
		goto J0x21;
	}
	return;
}
