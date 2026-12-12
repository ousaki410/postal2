Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowList.AppendItem'
function AppendItem()
{
	local @NULL NewElement;

	// End:0x225
	if(bTreeSort)
	{
		// End:0xB8
		if(__NFUN_130__(__NFUN_119__(Next, none), __NFUN_119__(Last, self)))
		{
			// End:0x6D
			if(__NFUN_153__(Compare(NewElement, Last), 0))
			{
				Node = Last;
				Node.InsertItemAfter(NewElement, false);
				Node.GraftRight(NewElement);
				return;
			}
			// End:0xB8
			if(__NFUN_152__(Compare(NewElement, Next), 0))
			{
				Node = Next;
				Node.InsertItemBefore(NewElement);
				Node.GraftLeft(NewElement);
				return;
			}
		}
		Node = self;
		J0xBF:

		// End:0x222 [Loop If]
		if(true)
		{
			// End:0xD8
			if(__NFUN_114__(Node, self))
			{
				test = 1;				
			}
			else
			{
				test = Compare(NewElement, Node);
			}
			// End:0x113
			if(__NFUN_154__(test, 0))
			{
				Node.InsertItemAfter(NewElement, false);
				return;				
			}
			else
			{
				// End:0x1CB
				if(__NFUN_151__(test, 0))
				{
					OldNode = Node;
					Node = Node.BranchRight;
					// End:0x1C8
					if(__NFUN_114__(Node, none))
					{
						temp = OldNode;
						J0x153:

						// End:0x19D [Loop If]
						if(__NFUN_130__(__NFUN_119__(temp.Next, none), __NFUN_114__(temp.Next.ParentNode, none)))
						{
							temp = temp.Next;
							// [Loop Continue]
							goto J0x153;
						}
						temp.InsertItemAfter(NewElement, false);
						OldNode.GraftRight(NewElement);
						return;
					}					
				}
				else
				{
					OldNode = Node;
					Node = Node.BranchLeft;
					// End:0x21F
					if(__NFUN_114__(Node, none))
					{
						OldNode.InsertItemBefore(NewElement);
						OldNode.GraftLeft(NewElement);
						return;
					}
				}
			}
			// [Loop Continue]
			goto J0xBF;
		}		
	}
	else
	{
		DoAppendItem(NewElement);
	}
	return;
}
