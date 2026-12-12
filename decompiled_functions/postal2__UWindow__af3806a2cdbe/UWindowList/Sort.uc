Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowList.Sort'
function Sort()
{
	local @NULL ReturnValue;

	// End:0x33
	if(bTreeSort)
	{
		// End:0x1A
		if(bSortSuspended)
		{
			ContinueSort();
			return self;
		}
		CurrentSortItem = Next;
		DisconnectList();
		ContinueSort();
		return self;
	}
	CurrentItem = self;
	J0x3A:

	// End:0x218 [Loop If]
	if(__NFUN_119__(CurrentItem, none))
	{
		S = CurrentItem.Next;
		Best = CurrentItem.Next;
		Previous = CurrentItem;
		BestPrev = CurrentItem;
		J0x83:

		// End:0xE5 [Loop If]
		if(__NFUN_119__(S, none))
		{
			// End:0xC3
			if(__NFUN_152__(CurrentItem.Compare(S, Best), 0))
			{
				Best = S;
				BestPrev = Previous;
			}
			Previous = S;
			S = S.Next;
			// [Loop Continue]
			goto J0x83;
		}
		// End:0x201
		if(__NFUN_119__(Best, CurrentItem.Next))
		{
			BestPrev.Next = Best.Next;
			// End:0x14B
			if(__NFUN_119__(BestPrev.Next, none))
			{
				BestPrev.Next.Prev = BestPrev;
			}
			Best.Prev = CurrentItem;
			Best.Next = CurrentItem.Next;
			CurrentItem.Next.Prev = Best;
			CurrentItem.Next = Best;
			// End:0x201
			if(__NFUN_114__(Sentinel.Last, Best))
			{
				Sentinel.Last = BestPrev;
				// End:0x201
				if(__NFUN_114__(Sentinel.Last, none))
				{
					Sentinel.Last = Sentinel;
				}
			}
		}
		CurrentItem = CurrentItem.Next;
		// [Loop Continue]
		goto J0x3A;
	}
	return self;
	return;
}
