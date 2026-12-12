Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowWindow.LMouseUp'
function LMouseUp()
{
	local float X;

	// End:0xBD
	if(bMouseDown)
	{
		// End:0x82
		if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_129__(bIgnoreLDoubleClick), __NFUN_178__(__NFUN_186__(__NFUN_175__(X, ClickX)), float(1))), __NFUN_178__(__NFUN_175__(Y, ClickY), float(1))), __NFUN_176__(GetLevel().TimeSeconds, __NFUN_174__(ClickTime, 0.6000000))))
		{
			DoubleClick(X, Y);
			ClickTime = 0.0000000;			
		}
		else
		{
			ClickTime = GetLevel().TimeSeconds;
			ClickX = X;
			ClickY = Y;
			Click(X, Y);
		}
	}
	bMouseDown = false;
	return;
}
