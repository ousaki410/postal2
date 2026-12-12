Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2InventorySelector.Navigate'
function Navigate()
{
	local int XDelta;

	MinRow = __NFUN_146__(4, 1);
	MinCol = IconsPerRow;
	// End:0xB6
	if(__NFUN_154__(SelectedItem, -1))
	{
		i = 0;
		J0x2C:

		// End:0xB3 [Loop If]
		if(__NFUN_150__(i, DisplayItems.Length))
		{
			// End:0xA9
			if(__NFUN_130__(__NFUN_150__(DisplayItems[i].RowIndex, MinRow), __NFUN_150__(DisplayItems[i].ColIndex, MinCol)))
			{
				SelectedItem = i;
				MinRow = DisplayItems[i].RowIndex;
				MinCol = DisplayItems[i].ColIndex;
			}
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x2C;
		}		
	}
	else
	{
		OldSelectedItem = SelectedItem;
		YCur = DisplayItems[SelectedItem].RowIndex;
		XCur = __NFUN_147__(DisplayItems[SelectedItem].ColIndex, SelectOffset[DisplayItems[SelectedItem].RowIndex]);
		__NFUN_161__(XCur, XDelta);
		__NFUN_161__(YCur, YDelta);
		// End:0x13F
		if(__NFUN_150__(XCur, 0))
		{
			XCur = 0;
			ScrollRow(YCur, -1);
		}
		// End:0x168
		if(__NFUN_153__(XCur, IconsPerRow))
		{
			XCur = __NFUN_147__(IconsPerRow, 1);
			ScrollRow(YCur, 1);
		}
		J0x168:

		// End:0x280 [Loop If]
		if(__NFUN_129__(bDone))
		{
			SelectedItem = -1;
			i = 0;
			J0x185:

			// End:0x1FB [Loop If]
			if(__NFUN_150__(i, DisplayItems.Length))
			{
				// End:0x1F1
				if(__NFUN_130__(__NFUN_154__(DisplayItems[i].RowIndex, YCur), __NFUN_154__(__NFUN_147__(DisplayItems[i].ColIndex, SelectOffset[DisplayItems[i].RowIndex]), XCur)))
				{
					SelectedItem = i;
					// [Explicit Break]
					goto J0x1FB;
				}
				__NFUN_165__(i);
				// [Loop Continue]
				goto J0x185;
			}
			J0x1FB:

			// End:0x275
			if(__NFUN_154__(SelectedItem, -1))
			{
				__NFUN_161__(YCur, YDelta);
				__NFUN_161__(XCur, XDelta);
				// End:0x272
				if(__NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_150__(YCur, 0), __NFUN_151__(YCur, __NFUN_147__(4, 1))), __NFUN_150__(XCur, 0)), __NFUN_151__(XCur, __NFUN_147__(IconsPerRow, 1))))
				{
					bDone = true;
					SelectedItem = OldSelectedItem;
				}				
			}
			else
			{
				bDone = true;
			}
			// [Loop Continue]
			goto J0x168;
		}
		// End:0x29A
		if(__NFUN_154__(SelectedItem, -1))
		{
			SelectedItem = OldSelectedItem;
		}
	}
	GetSoundActor().__NFUN_264__(GoodClickSound);
	RefreshArrows();
	bUpdateMouseSelection = false;
	// End:0x311
	if(__NFUN_155__(SelectedItem, -1))
	{
		HelpTitle = P2PowerupInv(DisplayItems[SelectedItem].Inv).PowerupName;
		HelpText = P2PowerupInv(DisplayItems[SelectedItem].Inv).PowerupDesc;
	}
	return;
}
