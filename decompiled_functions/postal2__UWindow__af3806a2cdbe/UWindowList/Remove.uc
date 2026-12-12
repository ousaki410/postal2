Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowList.Remove'
function Remove()
{
	local @NULL t;

	// End:0x1F
	if(__NFUN_119__(Next, none))
	{
		Next.Prev = Prev;
	}
	// End:0x3E
	if(__NFUN_119__(Prev, none))
	{
		Prev.Next = Next;
	}
	// End:0x1BD
	if(__NFUN_119__(Sentinel, none))
	{
		// End:0x15F
		if(__NFUN_130__(Sentinel.bTreeSort, __NFUN_119__(ParentNode, none)))
		{
			// End:0xFA
			if(__NFUN_119__(BranchLeft, none))
			{
				// End:0x9B
				if(__NFUN_114__(ParentNode.BranchLeft, self))
				{
					ParentNode.GraftLeft(BranchLeft);
				}
				// End:0xC3
				if(__NFUN_114__(ParentNode.BranchRight, self))
				{
					ParentNode.GraftRight(BranchLeft);
				}
				t = BranchLeft.RightMost();
				// End:0xF7
				if(__NFUN_119__(t, none))
				{
					t.GraftRight(BranchRight);
				}				
			}
			else
			{
				// End:0x122
				if(__NFUN_114__(ParentNode.BranchLeft, self))
				{
					ParentNode.GraftLeft(BranchRight);
				}
				// End:0x14A
				if(__NFUN_114__(ParentNode.BranchRight, self))
				{
					ParentNode.GraftRight(BranchRight);
				}
			}
			ParentNode = none;
			BranchLeft = none;
			BranchRight = none;
		}
		__NFUN_166__(Sentinel.InternalCount);
		Sentinel.bItemOrderChanged = true;
		// End:0x1A8
		if(__NFUN_114__(Sentinel.Last, self))
		{
			Sentinel.Last = Prev;
		}
		Prev = none;
		Next = none;
		Sentinel = none;
	}
	return;
}
