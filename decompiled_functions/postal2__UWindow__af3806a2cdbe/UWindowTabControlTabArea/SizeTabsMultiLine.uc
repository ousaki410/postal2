Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowTabControlTabArea.SizeTabsMultiLine'
function SizeTabsMultiLine()
{
	local @NULL C;

	TabOffset = 0;
	FirstShown = none;
	TabRows = 1;
	bTryAnotherRow = true;
	J0x1D:

	// End:0x1D7 [Loop If]
	if(__NFUN_130__(bTryAnotherRow, __NFUN_152__(TabRows, 10)))
	{
		bTryAnotherRow = false;
		j = 0;
		J0x43:

		// End:0x7A [Loop If]
		if(__NFUN_150__(j, TabRows))
		{
			RowWidths[j] = 0.0000000;
			TabCounts[j] = 0;
			__NFUN_165__(j);
			// [Loop Continue]
			goto J0x43;
		}
		i = UWindowTabControlItem(UWindowTabControl(ParentWindow).Items.Next);
		J0xA1:

		// End:0x1D4 [Loop If]
		if(__NFUN_119__(i, none))
		{
			LookAndFeel.Tab_GetTabSize(self, C, RemoveAmpersand(i.Caption), W, H);
			i.TabWidth = W;
			i.TabHeight = H;
			MinRow = 0;
			j = 1;
			J0x115:

			// End:0x154 [Loop If]
			if(__NFUN_150__(j, TabRows))
			{
				// End:0x14A
				if(__NFUN_176__(RowWidths[j], RowWidths[MinRow]))
				{
					MinRow = j;
				}
				__NFUN_165__(j);
				// [Loop Continue]
				goto J0x115;
			}
			// End:0x185
			if(__NFUN_177__(__NFUN_174__(RowWidths[MinRow], W), WinWidth))
			{
				__NFUN_165__(TabRows);
				bTryAnotherRow = true;
				// [Explicit Break]
				goto J0x1D4;				
			}
			else
			{
				__NFUN_184__(RowWidths[MinRow], W);
				__NFUN_165__(TabCounts[MinRow]);
				i.RowNumber = MinRow;
			}
			i = UWindowTabControlItem(i.Next);
			// [Loop Continue]
			goto J0xA1;
		}
		J0x1D4:

		// [Loop Continue]
		goto J0x1D;
	}
	Selected = UWindowTabControl(ParentWindow).SelectedTab;
	// End:0x28C
	if(__NFUN_151__(TabRows, 1))
	{
		i = UWindowTabControlItem(UWindowTabControl(ParentWindow).Items.Next);
		J0x222:

		// End:0x28C [Loop If]
		if(__NFUN_119__(i, none))
		{
			__NFUN_184__(i.TabWidth, __NFUN_172__(__NFUN_175__(WinWidth, RowWidths[i.RowNumber]), float(TabCounts[i.RowNumber])));
			i = UWindowTabControlItem(i.Next);
			// [Loop Continue]
			goto J0x222;
		}
	}
	j = 0;
	J0x293:

	// End:0x2BD [Loop If]
	if(__NFUN_150__(j, TabRows))
	{
		RowWidths[j] = 0.0000000;
		__NFUN_165__(j);
		// [Loop Continue]
		goto J0x293;
	}
	i = UWindowTabControlItem(UWindowTabControl(ParentWindow).Items.Next);
	J0x2E4:

	// End:0x3DF [Loop If]
	if(__NFUN_119__(i, none))
	{
		i.TabLeft = RowWidths[i.RowNumber];
		// End:0x370
		if(bArrangeRowsLikeTimHates)
		{
			i.TabTop = __NFUN_171__(__NFUN_173__(float(__NFUN_146__(i.RowNumber, __NFUN_147__(__NFUN_147__(TabRows, 1), Selected.RowNumber))), float(TabRows)), i.TabHeight);			
		}
		else
		{
			i.TabTop = __NFUN_171__(float(i.RowNumber), i.TabHeight);
		}
		__NFUN_184__(RowWidths[i.RowNumber], i.TabWidth);
		i = UWindowTabControlItem(i.Next);
		// [Loop Continue]
		goto J0x2E4;
	}
	return;
}
