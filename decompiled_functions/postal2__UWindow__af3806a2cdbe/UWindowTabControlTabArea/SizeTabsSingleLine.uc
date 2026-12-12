Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowTabControlTabArea.SizeTabsSingleLine'
function SizeTabsSingleLine()
{
	local @NULL C;

	ItemX = LookAndFeel.Size_TabXOffset;
	TabCount = 0;
	i = UWindowTabControlItem(UWindowTabControl(ParentWindow).Items.Next);
	J0x42:

	// End:0xF4 [Loop If]
	if(__NFUN_119__(i, none))
	{
		LookAndFeel.Tab_GetTabSize(self, C, RemoveAmpersand(i.Caption), W, H);
		i.TabWidth = W;
		i.TabHeight = __NFUN_174__(H, float(1));
		i.TabTop = 0.0000000;
		i.RowNumber = 0;
		__NFUN_165__(TabCount);
		i = UWindowTabControlItem(i.Next);
		// [Loop Continue]
		goto J0x42;
	}
	Selected = UWindowTabControl(ParentWindow).SelectedTab;
	J0x10D:

	// End:0x2F9 [Loop If]
	if(true)
	{
		ItemX = LookAndFeel.Size_TabXOffset;
		Count = 0;
		LastHidden = none;
		FirstShown = none;
		i = UWindowTabControlItem(UWindowTabControl(ParentWindow).Items.Next);
		J0x161:

		// End:0x235 [Loop If]
		if(__NFUN_119__(i, none))
		{
			// End:0x19D
			if(__NFUN_150__(Count, TabOffset))
			{
				i.TabLeft = -1.0000000;
				LastHidden = i;				
			}
			else
			{
				// End:0x1B3
				if(__NFUN_114__(FirstShown, none))
				{
					FirstShown = i;
				}
				i.TabLeft = ItemX;
				// End:0x1FD
				if(__NFUN_179__(__NFUN_174__(i.TabLeft, i.TabWidth), __NFUN_174__(WinWidth, float(5))))
				{
					bHaveMore = true;
				}
				__NFUN_184__(ItemX, i.TabWidth);
			}
			__NFUN_165__(Count);
			i = UWindowTabControlItem(i.Next);
			// [Loop Continue]
			goto J0x161;
		}
		// End:0x27E
		if(__NFUN_130__(__NFUN_130__(__NFUN_151__(TabOffset, 0), __NFUN_119__(LastHidden, none)), __NFUN_176__(__NFUN_174__(LastHidden.TabWidth, float(5)), __NFUN_175__(WinWidth, ItemX))))
		{
			__NFUN_166__(TabOffset);			
		}
		else
		{
			// End:0x2F3
			if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(bShowSelected, __NFUN_150__(TabOffset, __NFUN_147__(TabCount, 1))), __NFUN_119__(Selected, none)), __NFUN_119__(Selected, FirstShown)), __NFUN_177__(__NFUN_174__(Selected.TabLeft, Selected.TabWidth), __NFUN_175__(WinWidth, float(5)))))
			{
				__NFUN_165__(TabOffset);				
			}
			else
			{
				// [Explicit Break]
				goto J0x2F9;
			}
		}
		// [Loop Continue]
		goto J0x10D;
	}
	J0x2F9:

	bShowSelected = false;
	UWindowTabControl(ParentWindow).LeftButton.bDisabled = __NFUN_152__(TabOffset, 0);
	UWindowTabControl(ParentWindow).RightButton.bDisabled = __NFUN_129__(bHaveMore);
	TabRows = 1;
	return;
}
