Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:348 Names Offset:64 Exports Count:412 Exports Offset:115643 Imports Count:133 Imports Offset:114451
GUID:9D90855E442CFCAE63FCD1B38BD2276F
Generations Count:1
Performing command: 'obj decompile UTServerAdmin.ListItem.MoveElementDown'
function MoveElementDown()
{
	local @NULL first;

	// End:0x145
	if(__NFUN_119__(MoveItem, none))
	{
		TempCount = Count;
		J0x16:

		// End:0x133 [Loop If]
		if(__NFUN_130__(__NFUN_151__(TempCount, 0), __NFUN_119__(MoveItem.Next, none)))
		{
			TempItem = MoveItem.Next;
			MoveItem.Next = TempItem.Next;
			// End:0x99
			if(__NFUN_119__(MoveItem.Next, none))
			{
				MoveItem.Next.Prev = MoveItem;
			}
			TempItem.Prev = MoveItem.Prev;
			// End:0xE7
			if(__NFUN_119__(TempItem.Prev, none))
			{
				TempItem.Prev.Next = TempItem;
			}
			MoveItem.Prev = TempItem;
			TempItem.Next = MoveItem;
			// End:0x129
			if(__NFUN_114__(MoveItem, first))
			{
				first = TempItem;
			}
			__NFUN_166__(TempCount);
			// [Loop Continue]
			goto J0x16;
		}
		Count = __NFUN_147__(Count, TempCount);
	}
	return;
}
