Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowWindow.RMouseUp'
function RMouseUp()
{
	local float X;

	// End:0xBF
	if(bRMouseDown)
	{
		// End:0x84
		if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_129__(bIgnoreRDoubleClick), __NFUN_178__(__NFUN_186__(__NFUN_175__(X, RClickX)), float(1))), __NFUN_178__(__NFUN_186__(__NFUN_175__(Y, RClickY)), float(1))), __NFUN_176__(GetLevel().TimeSeconds, __NFUN_174__(RClickTime, 0.6000000))))
		{
			RDoubleClick(X, Y);
			RClickTime = 0.0000000;			
		}
		else
		{
			RClickTime = GetLevel().TimeSeconds;
			RClickX = X;
			RClickY = Y;
			RClick(X, Y);
		}
	}
	bRMouseDown = false;
	return;
}
