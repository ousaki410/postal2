Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowComboList.BeforePaint'
function BeforePaint()
{
	local @NULL C;

	C.Font = Root.Fonts[0];
	C.SetPos(0.0000000, 0.0000000);
	MaxWidth = Owner.EditBoxWidth;
	ExtraWidth = __NFUN_171__(float(__NFUN_146__(HBorder, TextBorder)), float(2));
	Count = Items.Count();
	// End:0xA2
	if(__NFUN_151__(Count, MaxVisible))
	{
		__NFUN_184__(ExtraWidth, LookAndFeel.Size_ScrollbarWidth);		
	}
	else
	{
		VertSB.pos = 0.0000000;
	}
	i = UWindowComboListItem(Items.Next);
	J0xCF:

	// End:0x165 [Loop If]
	if(__NFUN_119__(i, none))
	{
		TextSize(C, RemoveAmpersand(i.Value), W, H);
		// End:0x12B
		if(__NFUN_177__(__NFUN_174__(W, ExtraWidth), MaxWidth))
		{
			MaxWidth = __NFUN_174__(W, ExtraWidth);
		}
		// End:0x149
		if(__NFUN_177__(H, float(ItemHeight)))
		{
			ItemHeight = int(H);
		}
		i = UWindowComboListItem(i.Next);
		// [Loop Continue]
		goto J0xCF;
	}
	WinWidth = MaxWidth;
	// End:0x18D
	if(__NFUN_151__(Count, MaxVisible))
	{
		iItemsVisible = MaxVisible;		
	}
	else
	{
		iItemsVisible = Count;
	}
	WinHeight = __NFUN_174__(float(__NFUN_144__(ItemHeight, iItemsVisible)), float(__NFUN_144__(VBorder, 2)));
	ListX = __NFUN_175__(__NFUN_174__(Owner.EditAreaDrawX, Owner.EditBoxWidth), WinWidth);
	ListY = __NFUN_174__(Owner.Button.WinTop, Owner.Button.WinHeight);
	// End:0x2DE
	if(__NFUN_151__(Count, MaxVisible))
	{
		VertSB.ShowWindow();
		VertSB.SetRange(0.0000000, float(Count), float(MaxVisible));
		VertSB.WinLeft = __NFUN_175__(__NFUN_175__(WinWidth, LookAndFeel.Size_ScrollbarWidth), float(HBorder));
		VertSB.WinTop = float(HBorder);
		VertSB.WinWidth = LookAndFeel.Size_ScrollbarWidth;
		VertSB.WinHeight = __NFUN_175__(WinHeight, float(__NFUN_144__(2, VBorder)));		
	}
	else
	{
		VertSB.HideWindow();
	}
	Owner.WindowToGlobal(ListX, ListY, WinLeft, WinTop);
	return;
}
