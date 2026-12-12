Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowScrollingDialogClient.BeforePaint'
function BeforePaint()
{
	local @NULL C;

	// End:0x22
	if(__NFUN_119__(FixedArea, none))
	{
		FixedHeight = FixedArea.WinHeight;		
	}
	else
	{
		FixedHeight = 0.0000000;
	}
	ClientWidth = ClientArea.DesiredWidth;
	ClientHeight = ClientArea.DesiredHeight;
	// End:0x6F
	if(__NFUN_178__(ClientWidth, WinWidth))
	{
		ClientWidth = WinWidth;
	}
	// End:0x97
	if(__NFUN_178__(ClientHeight, __NFUN_175__(WinHeight, FixedHeight)))
	{
		ClientHeight = __NFUN_175__(WinHeight, FixedHeight);
	}
	ClientArea.SetSize(ClientWidth, ClientHeight);
	bShowVertSB = __NFUN_177__(ClientHeight, __NFUN_175__(WinHeight, FixedHeight));
	bShowHorizSB = __NFUN_177__(ClientWidth, WinWidth);
	// End:0x16C
	if(bShowHorizSB)
	{
		ClientHeight = ClientArea.DesiredHeight;
		// End:0x142
		if(__NFUN_178__(ClientHeight, __NFUN_175__(__NFUN_175__(WinHeight, LookAndFeel.Size_ScrollbarWidth), FixedHeight)))
		{
			ClientHeight = __NFUN_175__(__NFUN_175__(WinHeight, LookAndFeel.Size_ScrollbarWidth), FixedHeight);
		}
		bShowVertSB = __NFUN_177__(ClientHeight, __NFUN_175__(__NFUN_175__(WinHeight, LookAndFeel.Size_ScrollbarWidth), FixedHeight));
	}
	// End:0x316
	if(bShowVertSB)
	{
		VertSB.ShowWindow();
		VertSB.WinTop = 0.0000000;
		VertSB.WinLeft = __NFUN_175__(WinWidth, LookAndFeel.Size_ScrollbarWidth);
		VertSB.WinWidth = LookAndFeel.Size_ScrollbarWidth;
		// End:0x2BD
		if(bShowHorizSB)
		{
			BRBitmap.ShowWindow();
			BRBitmap.WinWidth = LookAndFeel.Size_ScrollbarWidth;
			BRBitmap.WinHeight = LookAndFeel.Size_ScrollbarWidth;
			BRBitmap.WinTop = __NFUN_175__(__NFUN_175__(WinHeight, LookAndFeel.Size_ScrollbarWidth), FixedHeight);
			BRBitmap.WinLeft = __NFUN_175__(WinWidth, LookAndFeel.Size_ScrollbarWidth);
			BRBitmap.t = GetLookAndFeelTexture();
			VertSB.WinHeight = __NFUN_175__(__NFUN_175__(WinHeight, LookAndFeel.Size_ScrollbarWidth), FixedHeight);			
		}
		else
		{
			BRBitmap.HideWindow();
			VertSB.WinHeight = __NFUN_175__(WinHeight, FixedHeight);
		}
		VertSB.SetRange(0.0000000, ClientHeight, VertSB.WinHeight, 10.0000000);		
	}
	else
	{
		BRBitmap.HideWindow();
		VertSB.HideWindow();
		VertSB.pos = 0.0000000;
	}
	// End:0x42F
	if(bShowHorizSB)
	{
		HorizSB.ShowWindow();
		HorizSB.WinLeft = 0.0000000;
		HorizSB.WinTop = __NFUN_175__(__NFUN_175__(WinHeight, LookAndFeel.Size_ScrollbarWidth), FixedHeight);
		HorizSB.WinHeight = LookAndFeel.Size_ScrollbarWidth;
		// End:0x3EC
		if(bShowVertSB)
		{
			HorizSB.WinWidth = __NFUN_175__(WinWidth, LookAndFeel.Size_ScrollbarWidth);			
		}
		else
		{
			HorizSB.WinWidth = WinWidth;
		}
		HorizSB.SetRange(0.0000000, ClientWidth, HorizSB.WinWidth, 10.0000000);		
	}
	else
	{
		HorizSB.HideWindow();
		HorizSB.pos = 0.0000000;
	}
	ClientArea.WinLeft = __NFUN_169__(HorizSB.pos);
	ClientArea.WinTop = __NFUN_169__(VertSB.pos);
	// End:0x504
	if(__NFUN_119__(FixedArea, none))
	{
		FixedArea.WinLeft = 0.0000000;
		FixedArea.WinTop = __NFUN_175__(WinHeight, FixedHeight);
		// End:0x504
		if(__NFUN_181__(FixedArea.WinWidth, WinWidth))
		{
			FixedArea.SetSize(WinWidth, FixedArea.WinHeight);
		}
	}
	super(UWindowWindow).BeforePaint(C, X, Y);
	return;
}
