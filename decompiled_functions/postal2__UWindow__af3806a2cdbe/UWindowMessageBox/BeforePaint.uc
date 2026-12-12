Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowMessageBox.BeforePaint'
function BeforePaint()
{
	local @NULL C;

	// End:0x130
	if(__NFUN_129__(bSetupSize))
	{
		LookAndFeel.FW_SetupWindowTitle(self, C);
		TextSize(C, WindowTitle, tW, tH);
		MessageBoxWidth = float(__NFUN_250__(int(MessageBoxWidth), int(__NFUN_174__(__NFUN_174__(tW, float(22)), float(15)))));
		MessageBoxWidth = float(__NFUN_249__(int(MessageBoxWidth), int(C.ClipX)));
		SetSize(MessageBoxWidth, WinHeight);
		R = LookAndFeel.FW_GetClientArea(self);
		SetSize(MessageBoxWidth, __NFUN_174__(__NFUN_175__(WinHeight, float(R.H)), UWindowMessageBoxCW(ClientArea).GetHeight(C)));
		WinLeft = float(int(__NFUN_172__(__NFUN_175__(Root.WinWidth, WinWidth), float(2))));
		WinTop = float(int(__NFUN_172__(__NFUN_175__(Root.WinHeight, WinHeight), float(2))));
		bSetupSize = true;
	}
	super.BeforePaint(C, X, Y);
	return;
}
