Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:348 Names Offset:64 Exports Count:412 Exports Offset:115643 Imports Count:133 Imports Offset:114451
GUID:9D90855E442CFCAE63FCD1B38BD2276F
Generations Count:1
Performing command: 'obj decompile UTServerAdmin.ListItem.MoveElementUp'
function MoveElementUp()
{
	local @NULL first;

	// End:0x145
	if(__NFUN_119__(MoveItem, none))
	{
		TempCount = Count;
		J0x16:

		// End:0x133 [Loop If]
		if(__NFUN_130__(__NFUN_151__(TempCount, 0), __NFUN_119__(MoveItem.Prev, none)))
		{
			TempItem = MoveItem.Prev;
			MoveItem.Prev = TempItem.Prev;
			// End:0x99
			if(__NFUN_119__(MoveItem.Prev, none))
			{
				MoveItem.Prev.Next = MoveItem;
			}
			TempItem.Next = MoveItem.Next;
			// End:0xE7
			if(__NFUN_119__(TempItem.Next, none))
			{
				TempItem.Next.Prev = TempItem;
			}
			MoveItem.Next = TempItem;
			TempItem.Prev = MoveItem;
			// End:0x129
			if(__NFUN_114__(TempItem, first))
			{
				first = MoveItem;
			}
			__NFUN_166__(TempCount);
			// [Loop Continue]
			goto J0x16;
		}
		Count = __NFUN_147__(Count, TempCount);
	}
	return;
}
