Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowMessageBoxCW.BeforePaint'
function BeforePaint()
{
	local @NULL C;

	super(UWindowWindow).BeforePaint(C, X, Y);
	MessageArea.SetSize(__NFUN_175__(WinWidth, __NFUN_171__(MB_BorderW, float(2))), __NFUN_175__(__NFUN_175__(WinHeight, __NFUN_171__(MB_BorderH, float(2))), MB_ButtonAreaHeight));
	switch(Buttons)
	{
		// End:0x121
		case 3:
			CancelButton.WinLeft = __NFUN_175__(WinWidth, __NFUN_174__(MB_ButtonWidth, MB_ButtonBorderW));
			CancelButton.WinTop = __NFUN_175__(WinHeight, MB_ButtonDistFromFrameBottom);
			NoButton.WinLeft = __NFUN_175__(WinWidth, __NFUN_171__(__NFUN_174__(MB_ButtonWidth, MB_ButtonBorderW), float(2)));
			NoButton.WinTop = __NFUN_175__(WinHeight, MB_ButtonDistFromFrameBottom);
			YesButton.WinLeft = __NFUN_175__(WinWidth, __NFUN_171__(__NFUN_174__(MB_ButtonWidth, MB_ButtonBorderW), float(3)));
			YesButton.WinTop = __NFUN_175__(WinHeight, MB_ButtonDistFromFrameBottom);
			// End:0x279
			break;
		// End:0x1A9
		case 0:
			NoButton.WinLeft = __NFUN_175__(WinWidth, __NFUN_174__(MB_ButtonWidth, MB_ButtonBorderW));
			NoButton.WinTop = __NFUN_175__(WinHeight, MB_ButtonDistFromFrameBottom);
			YesButton.WinLeft = __NFUN_175__(WinWidth, __NFUN_171__(__NFUN_174__(MB_ButtonWidth, MB_ButtonBorderW), float(2)));
			YesButton.WinTop = __NFUN_175__(WinHeight, MB_ButtonDistFromFrameBottom);
			// End:0x279
			break;
		// End:0x231
		case 1:
			CancelButton.WinLeft = __NFUN_175__(WinWidth, __NFUN_174__(MB_ButtonWidth, MB_ButtonBorderW));
			CancelButton.WinTop = __NFUN_175__(WinHeight, MB_ButtonDistFromFrameBottom);
			OKButton.WinLeft = __NFUN_175__(WinWidth, __NFUN_171__(__NFUN_174__(MB_ButtonWidth, MB_ButtonBorderW), float(2)));
			OKButton.WinTop = __NFUN_175__(WinHeight, MB_ButtonDistFromFrameBottom);
			// End:0x279
			break;
		// End:0x276
		case 2:
			OKButton.WinLeft = __NFUN_175__(WinWidth, __NFUN_174__(MB_ButtonWidth, MB_ButtonBorderW));
			OKButton.WinTop = __NFUN_175__(WinHeight, MB_ButtonDistFromFrameBottom);
			// End:0x279
			break;
		// End:0xFFFF
		default:
			break;
	}
	return;
}
