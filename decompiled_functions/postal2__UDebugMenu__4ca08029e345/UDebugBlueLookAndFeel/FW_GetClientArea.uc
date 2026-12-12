Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:560 Names Offset:64 Exports Count:475 Exports Offset:220368 Imports Count:301 Imports Offset:217694
GUID:AADAD7E64E128855D5284181A999BED3
Generations Count:1
Performing command: 'obj decompile UDebugMenu.UDebugBlueLookAndFeel.FW_GetClientArea'
function FW_GetClientArea()
{
	local @NULL W;

	R.X = FrameL.W;
	R.Y = FrameT.H;
	R.W = int(__NFUN_175__(W.WinWidth, float(__NFUN_146__(FrameL.W, FrameR.W))));
	// End:0xA9
	if(W.bStatusBar)
	{
		R.H = int(__NFUN_175__(W.WinHeight, float(__NFUN_146__(FrameT.H, FrameSB.H))));		
	}
	else
	{
		R.H = int(__NFUN_175__(W.WinHeight, float(__NFUN_146__(FrameT.H, FrameB.H))));
	}
	return R;
	return;
}
