Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowHScrollbar.Tick'
function Tick()
{
	local float Delta;

	// End:0x0B
	if(bDragging)
	{
		return;
	}
	bLeft = false;
	bRight = false;
	// End:0x61
	if(bMouseDown)
	{
		GetMouseXY(X, Y);
		bLeft = __NFUN_176__(X, ThumbStart);
		bRight = __NFUN_177__(X, __NFUN_174__(ThumbStart, ThumbWidth));
	}
	// End:0xCD
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(bMouseDown, __NFUN_177__(NextClickTime, float(0))), __NFUN_176__(NextClickTime, GetLevel().TimeSeconds)), bLeft))
	{
		Scroll(__NFUN_169__(__NFUN_175__(MaxVisible, float(1))));
		NextClickTime = __NFUN_174__(GetLevel().TimeSeconds, 0.1000000);
	}
	// End:0x137
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(bMouseDown, __NFUN_177__(NextClickTime, float(0))), __NFUN_176__(NextClickTime, GetLevel().TimeSeconds)), bRight))
	{
		Scroll(__NFUN_175__(MaxVisible, float(1)));
		NextClickTime = __NFUN_174__(GetLevel().TimeSeconds, 0.1000000);
	}
	// End:0x167
	if(__NFUN_132__(__NFUN_129__(bMouseDown), __NFUN_130__(__NFUN_129__(bLeft), __NFUN_129__(bRight))))
	{
		NextClickTime = 0.0000000;
	}
	return;
}
