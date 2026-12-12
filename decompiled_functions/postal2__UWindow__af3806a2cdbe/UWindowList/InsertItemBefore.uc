Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowList.InsertItemBefore'
function InsertItemBefore()
{
	local @NULL NewElement;

	assert(__NFUN_119__(Sentinel, self));
	NewElement.BranchLeft = none;
	NewElement.BranchRight = none;
	NewElement.ParentNode = none;
	NewElement.Sentinel = Sentinel;
	NewElement.BranchLeft = none;
	NewElement.BranchRight = none;
	NewElement.ParentNode = none;
	NewElement.Prev = Prev;
	Prev.Next = NewElement;
	Prev = NewElement;
	NewElement.Next = self;
	// End:0xEA
	if(__NFUN_114__(Sentinel.Next, self))
	{
		Sentinel.Next = NewElement;
	}
	__NFUN_165__(Sentinel.InternalCount);
	Sentinel.bItemOrderChanged = true;
	return;
}
