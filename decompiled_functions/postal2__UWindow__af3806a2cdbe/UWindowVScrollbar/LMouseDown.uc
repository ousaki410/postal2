Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowVScrollbar.LMouseDown'
function LMouseDown()
{
	local float X;

	super.LMouseDown(X, Y);
	// End:0x1B
	if(bDisabled)
	{
		return;
	}
	// End:0x5A
	if(__NFUN_176__(Y, ThumbStart))
	{
		Scroll(__NFUN_169__(__NFUN_175__(MaxVisible, float(1))));
		NextClickTime = __NFUN_174__(GetLevel().TimeSeconds, 0.5000000);
		return;
	}
	// End:0x9E
	if(__NFUN_177__(Y, __NFUN_174__(ThumbStart, ThumbHeight)))
	{
		Scroll(__NFUN_175__(MaxVisible, float(1)));
		NextClickTime = __NFUN_174__(GetLevel().TimeSeconds, 0.5000000);
		return;
	}
	// End:0xF0
	if(__NFUN_130__(__NFUN_179__(Y, ThumbStart), __NFUN_178__(Y, __NFUN_174__(ThumbStart, ThumbHeight))))
	{
		DragY = __NFUN_175__(Y, ThumbStart);
		bDragging = true;
		Root.CaptureMouse();
		return;
	}
	bDragging = true;
	Root.CaptureMouse();
	return;
}
