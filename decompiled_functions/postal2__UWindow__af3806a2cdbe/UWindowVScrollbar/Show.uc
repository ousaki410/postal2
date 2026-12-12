Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowVScrollbar.Show'
function Show()
{
	local float P;

	// End:0x0F
	if(__NFUN_176__(P, float(0)))
	{
		return;
	}
	// End:0x27
	if(__NFUN_177__(P, __NFUN_174__(MaxPos, MaxVisible)))
	{
		return;
	}
	J0x27:

	// End:0x4C [Loop If]
	if(__NFUN_176__(P, pos))
	{
		// End:0x49
		if(__NFUN_129__(Scroll(-1.0000000)))
		{
			// [Explicit Break]
			goto J0x4C;
		}
		// [Loop Continue]
		goto J0x27;
	}
	J0x4C:

	// End:0x7D [Loop If]
	if(__NFUN_177__(__NFUN_175__(P, pos), __NFUN_175__(MaxVisible, float(1))))
	{
		// End:0x7A
		if(__NFUN_129__(Scroll(1.0000000)))
		{
			// [Explicit Break]
			goto J0x7D;
		}
		// [Loop Continue]
		goto J0x4C;
	}
	J0x7D:

	return;
}
