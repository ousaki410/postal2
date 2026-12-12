Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowList.ContinueSort'
function ContinueSort()
{
	local @NULL N;

	CompareCount = 0;
	bSortSuspended = false;
	J0x0F:

	// End:0x6B [Loop If]
	if(__NFUN_119__(CurrentSortItem, none))
	{
		N = CurrentSortItem.Next;
		AppendItem(CurrentSortItem);
		CurrentSortItem = N;
		// End:0x68
		if(__NFUN_130__(__NFUN_153__(CompareCount, 10000), bSuspendableSort))
		{
			bSortSuspended = true;
			return;
		}
		// [Loop Continue]
		goto J0x0F;
	}
	return;
}
