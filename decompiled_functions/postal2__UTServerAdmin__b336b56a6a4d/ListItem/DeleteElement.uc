Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:348 Names Offset:64 Exports Count:412 Exports Offset:115643 Imports Count:133 Imports Offset:114451
GUID:9D90855E442CFCAE63FCD1B38BD2276F
Generations Count:1
Performing command: 'obj decompile UTServerAdmin.ListItem.DeleteElement'
function DeleteElement()
{
	local @NULL first;

	TempItem = self;
	J0x07:

	// End:0x13D [Loop If]
	if(__NFUN_119__(TempItem, none))
	{
		// End:0x126
		if(__NFUN_132__(__NFUN_124__(TempItem.Data, SearchData), __NFUN_122__(SearchData, "")))
		{
			// End:0x8F
			if(__NFUN_132__(__NFUN_114__(TempItem, first), __NFUN_114__(TempItem.Prev, none)))
			{
				first = TempItem.Next;
				// End:0x8C
				if(__NFUN_119__(first, none))
				{
					first.Prev = none;
				}				
			}
			else
			{
				// End:0xC9
				if(__NFUN_119__(TempItem.Prev, none))
				{
					TempItem.Prev.Next = TempItem.Next;
				}
				// End:0x103
				if(__NFUN_119__(TempItem.Next, none))
				{
					TempItem.Next.Prev = TempItem.Prev;
				}
			}
			TempItem.Prev = none;
			TempItem.Next = none;
			// [Explicit Break]
			goto J0x13D;
		}
		TempItem = TempItem.Next;
		// [Loop Continue]
		goto J0x07;
	}
	J0x13D:

	return TempItem;
	return;
}
