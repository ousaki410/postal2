Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowWindow.GetMouseXY'
final function GetMouseXY()
{
	local float X;

	X = float(int(Root.MouseX));
	Y = float(int(Root.MouseY));
	P = self;
	J0x37:

	// End:0x93 [Loop If]
	if(__NFUN_119__(P, Root))
	{
		X = __NFUN_175__(X, P.WinLeft);
		Y = __NFUN_175__(Y, P.WinTop);
		P = P.ParentWindow;
		// [Loop Continue]
		goto J0x37;
	}
	return;
}
