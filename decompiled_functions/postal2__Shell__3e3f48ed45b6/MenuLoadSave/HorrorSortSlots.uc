Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuLoadSave.HorrorSortSlots'
function HorrorSortSlots()
{
	local int iStart;

	iSlotMax = __NFUN_249__(GetGameSingle().MySlotInfoMgr.NumSlots(), __NFUN_146__(iStart, iCount));
	iMover = iStart;
	J0x38:

	// End:0x115 [Loop If]
	if(__NFUN_150__(iMover, iSlotMax))
	{
		iIter = iStart;
		J0x52:

		// End:0xAC [Loop If]
		if(__NFUN_150__(iIter, iSlotMax))
		{
			// End:0xA2
			if(__NFUN_130__(__NFUN_155__(iMover, iIter), __NFUN_242__(__NFUN_150__(GetSlot(iMover).lTime, GetSlot(iIter).lTime), bAscending)))
			{
				// [Explicit Break]
				goto J0xAC;
			}
			__NFUN_165__(iIter);
			// [Loop Continue]
			goto J0x52;
		}
		J0xAC:

		// End:0x10B
		if(__NFUN_155__(iMover, iIter))
		{
			iIndex = aiSlotOrder[iMover];
			aiSlotOrder.Remove(iMover, 1);
			// End:0xEE
			if(__NFUN_150__(iMover, iIter))
			{
				__NFUN_166__(iIter);
			}
			aiSlotOrder.Insert(iIter, 1);
			aiSlotOrder[iIter] = iIndex;
		}
		__NFUN_165__(iMover);
		// [Loop Continue]
		goto J0x38;
	}
	return;
}
