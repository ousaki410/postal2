Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:348 Names Offset:64 Exports Count:412 Exports Offset:115643 Imports Count:133 Imports Offset:114451
GUID:9D90855E442CFCAE63FCD1B38BD2276F
Generations Count:1
Performing command: 'obj decompile UTServerAdmin.ListItem.AddSortedElement'
function AddSortedElement()
{
	local @NULL FirstElement;

	TempItem = FirstElement;
	J0x0B:

	// End:0x152 [Loop If]
	if(__NFUN_119__(TempItem, none))
	{
		// End:0x8F
		if(__NFUN_130__(__NFUN_120__(__NFUN_235__(TempItem.Tag), __NFUN_235__(NewElement.Tag)), __NFUN_114__(TempItem.Next, none)))
		{
			TempItem.Next = NewElement;
			NewElement.Prev = TempItem;
			NewElement.Next = none;
			// [Explicit Break]
			goto J0x152;			
		}
		else
		{
			// End:0x13B
			if(__NFUN_116__(__NFUN_235__(TempItem.Tag), __NFUN_235__(NewElement.Tag)))
			{
				// End:0xD6
				if(__NFUN_114__(TempItem.Prev, none))
				{
					FirstElement = NewElement;					
				}
				else
				{
					TempItem.Prev.Next = NewElement;
				}
				NewElement.Prev = TempItem.Prev;
				NewElement.Next = TempItem;
				TempItem.Prev = NewElement;
				// [Explicit Break]
				goto J0x152;
			}
		}
		TempItem = TempItem.Next;
		// [Loop Continue]
		goto J0x0B;
	}
	J0x152:

	return;
}
