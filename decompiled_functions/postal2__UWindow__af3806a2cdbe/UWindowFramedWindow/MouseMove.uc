Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowFramedWindow.MouseMove'
function MouseMove()
{
	local float X;

	H = LookAndFeel.FW_HitTest(self, X, Y);
	// End:0x71
	if(__NFUN_130__(bMoving, bMouseDown))
	{
		WinLeft = float(int(__NFUN_175__(__NFUN_174__(WinLeft, X), MoveX)));
		WinTop = float(int(__NFUN_175__(__NFUN_174__(WinTop, Y), MoveY)));		
	}
	else
	{
		bMoving = false;
	}
	Cursor = Root.NormalCursor;
	// End:0x131
	if(__NFUN_130__(bSizable, __NFUN_129__(bMoving)))
	{
		switch(H)
		{
			// End:0xAF
			case 0:
			// End:0xCB
			case 7:
				Cursor = Root.DiagCursor1;
				// End:0x131
				break;
			// End:0xD0
			case 2:
			// End:0xEC
			case 5:
				Cursor = Root.DiagCursor2;
				// End:0x131
				break;
			// End:0xF1
			case 3:
			// End:0x10D
			case 4:
				Cursor = Root.WECursor;
				// End:0x131
				break;
			// End:0x112
			case 1:
			// End:0x12E
			case 6:
				Cursor = Root.NSCursor;
				// End:0x131
				break;
			// End:0xFFFF
			default:
				break;
		}
	}
	else
	{
		// End:0x1E4
		if(__NFUN_130__(bTLSizing, bMouseDown))
		{
			Cursor = Root.DiagCursor1;
			OldW = WinWidth;
			OldH = WinHeight;
			SetSize(float(__NFUN_250__(int(MinWinWidth), int(__NFUN_175__(WinWidth, X)))), float(__NFUN_250__(int(MinWinHeight), int(__NFUN_175__(WinHeight, Y)))));
			WinLeft = float(int(__NFUN_175__(__NFUN_174__(WinLeft, OldW), WinWidth)));
			WinTop = float(int(__NFUN_175__(__NFUN_174__(WinTop, OldH), WinHeight)));			
		}
		else
		{
			bTLSizing = false;
		}
		// End:0x263
		if(__NFUN_130__(bTSizing, bMouseDown))
		{
			Cursor = Root.NSCursor;
			OldH = WinHeight;
			SetSize(WinWidth, float(__NFUN_250__(int(MinWinHeight), int(__NFUN_175__(WinHeight, Y)))));
			WinTop = float(int(__NFUN_175__(__NFUN_174__(WinTop, OldH), WinHeight)));			
		}
		else
		{
			bTSizing = false;
		}
		// End:0x2EF
		if(__NFUN_130__(bTRSizing, bMouseDown))
		{
			Cursor = Root.DiagCursor2;
			OldH = WinHeight;
			SetSize(float(__NFUN_250__(int(MinWinWidth), int(X))), float(__NFUN_250__(int(MinWinHeight), int(__NFUN_175__(WinHeight, Y)))));
			WinTop = float(int(__NFUN_175__(__NFUN_174__(WinTop, OldH), WinHeight)));			
		}
		else
		{
			bTRSizing = false;
		}
		// End:0x36E
		if(__NFUN_130__(bLSizing, bMouseDown))
		{
			Cursor = Root.WECursor;
			OldW = WinWidth;
			SetSize(float(__NFUN_250__(int(MinWinWidth), int(__NFUN_175__(WinWidth, X)))), WinHeight);
			WinLeft = float(int(__NFUN_175__(__NFUN_174__(WinLeft, OldW), WinWidth)));			
		}
		else
		{
			bLSizing = false;
		}
		// End:0x3BE
		if(__NFUN_130__(bRSizing, bMouseDown))
		{
			Cursor = Root.WECursor;
			SetSize(float(__NFUN_250__(int(MinWinWidth), int(X))), WinHeight);			
		}
		else
		{
			bRSizing = false;
		}
		// End:0x44A
		if(__NFUN_130__(bBLSizing, bMouseDown))
		{
			Cursor = Root.DiagCursor2;
			OldW = WinWidth;
			SetSize(float(__NFUN_250__(int(MinWinWidth), int(__NFUN_175__(WinWidth, X)))), float(__NFUN_250__(int(MinWinHeight), int(Y))));
			WinLeft = float(int(__NFUN_175__(__NFUN_174__(WinLeft, OldW), WinWidth)));			
		}
		else
		{
			bBLSizing = false;
		}
		// End:0x49A
		if(__NFUN_130__(bBSizing, bMouseDown))
		{
			Cursor = Root.NSCursor;
			SetSize(WinWidth, float(__NFUN_250__(int(MinWinHeight), int(Y))));			
		}
		else
		{
			bBSizing = false;
		}
		// End:0x4F7
		if(__NFUN_130__(bBRSizing, bMouseDown))
		{
			Cursor = Root.DiagCursor1;
			SetSize(float(__NFUN_250__(int(MinWinWidth), int(X))), float(__NFUN_250__(int(MinWinHeight), int(Y))));			
		}
		else
		{
			bBRSizing = false;
		}
		return;
	}
}
