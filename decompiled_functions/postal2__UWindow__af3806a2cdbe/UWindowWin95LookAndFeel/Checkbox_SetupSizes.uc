Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowWin95LookAndFeel.Checkbox_SetupSizes'
function Checkbox_SetupSizes()
{
	local @NULL W;

	W.TextSize(C, W.Text, tW, tH);
	W.WinHeight = float(__NFUN_250__(int(__NFUN_174__(tH, float(1))), 16));
	switch(W.Align)
	{
		// End:0x9C
		case 0:
			W.ImageX = __NFUN_175__(W.WinWidth, float(16));
			W.TextX = 0.0000000;
			// End:0x13A
			break;
		// End:0xDC
		case 1:
			W.ImageX = 0.0000000;
			W.TextX = __NFUN_175__(W.WinWidth, tW);
			// End:0x13A
			break;
		// End:0x137
		case 2:
			W.ImageX = __NFUN_172__(__NFUN_175__(W.WinWidth, float(16)), float(2));
			W.TextX = __NFUN_172__(__NFUN_175__(W.WinWidth, tW), float(2));
			// End:0x13A
			break;
		// End:0xFFFF
		default:
			break;
	}
	W.ImageY = __NFUN_172__(__NFUN_175__(W.WinHeight, float(16)), float(2));
	W.TextY = __NFUN_172__(__NFUN_175__(W.WinHeight, tH), float(2));
	// End:0x1F2
	if(W.bChecked)
	{
		W.UpTexture = Texture'UWindow.Icons.ChkChecked';
		W.DownTexture = Texture'UWindow.Icons.ChkChecked';
		W.OverTexture = Texture'UWindow.Icons.ChkChecked';
		W.DisabledTexture = Texture'UWindow.Icons.ChkCheckedDisabled';		
	}
	else
	{
		W.UpTexture = Texture'UWindow.Icons.ChkUnchecked';
		W.DownTexture = Texture'UWindow.Icons.ChkUnchecked';
		W.OverTexture = Texture'UWindow.Icons.ChkUnchecked';
		W.DisabledTexture = Texture'UWindow.Icons.ChkUncheckedDisabled';
	}
	return;
}
