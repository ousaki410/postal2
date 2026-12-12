Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowWindow.WindowToGlobal'
final function WindowToGlobal()
{
	local float WinX;

	GlobalX = WinX;
	GlobalY = WinY;
	P = self;
	J0x1D:

	// End:0x6D [Loop If]
	if(__NFUN_119__(P, Root))
	{
		__NFUN_184__(GlobalX, P.WinLeft);
		__NFUN_184__(GlobalY, P.WinTop);
		P = P.ParentWindow;
		// [Loop Continue]
		goto J0x1D;
	}
	return;
}
