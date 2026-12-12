Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowVSplitter.LMouseDown'
function LMouseDown()
{
	local float X;

	super.LMouseDown(X, Y);
	// End:0x58
	if(__NFUN_130__(__NFUN_130__(bSizable, __NFUN_179__(Y, SplitPos)), __NFUN_178__(Y, __NFUN_174__(SplitPos, float(7)))))
	{
		bSizing = true;
		Root.CaptureMouse();
	}
	return;
}
