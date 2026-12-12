Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowList.MoveItemSorted'
function MoveItemSorted()
{
	local @NULL item;

	// End:0x26
	if(bTreeSort)
	{
		item.Remove();
		AppendItem(item);		
	}
	else
	{
		L = Next;
		J0x31:

		// End:0x6C [Loop If]
		if(__NFUN_119__(L, none))
		{
			// End:0x55
			if(__NFUN_152__(Compare(item, L), 0))
			{
				// [Explicit Break]
				goto J0x6C;
			}
			L = L.Next;
			// [Loop Continue]
			goto J0x31;
		}
		J0x6C:

		// End:0xB7
		if(__NFUN_119__(L, item))
		{
			item.Remove();
			// End:0xA3
			if(__NFUN_114__(L, none))
			{
				AppendItem(item);				
			}
			else
			{
				L.InsertItemBefore(item);
			}
		}
	}
	return;
}
