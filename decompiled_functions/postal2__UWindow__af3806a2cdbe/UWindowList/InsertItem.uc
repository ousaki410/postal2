Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowList.InsertItem'
function InsertItem()
{
	local @NULL NewElement;

	NewElement.Next = Next;
	// End:0x33
	if(__NFUN_119__(Next, none))
	{
		Next.Prev = NewElement;
	}
	Next = NewElement;
	// End:0x54
	if(__NFUN_114__(Last, self))
	{
		Last = Next;
	}
	NewElement.Prev = self;
	NewElement.Sentinel = self;
	NewElement.BranchLeft = none;
	NewElement.BranchRight = none;
	NewElement.ParentNode = none;
	__NFUN_165__(Sentinel.InternalCount);
	Sentinel.bItemOrderChanged = true;
	return;
}
