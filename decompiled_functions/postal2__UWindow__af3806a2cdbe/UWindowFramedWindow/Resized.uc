Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowFramedWindow.Resized'
function Resized()
{
	local @NULL R;

	// End:0x2E
	if(__NFUN_114__(ClientArea, none))
	{
		__NFUN_231__(__NFUN_112__("Client Area is None for ", string(self)));
		return;
	}
	R = LookAndFeel.FW_GetClientArea(self);
	ClientArea.WinLeft = float(R.X);
	ClientArea.WinTop = float(R.Y);
	// End:0xE1
	if(__NFUN_132__(__NFUN_181__(float(R.W), ClientArea.WinWidth), __NFUN_181__(float(R.H), ClientArea.WinHeight)))
	{
		ClientArea.SetSize(float(R.W), float(R.H));
	}
	return;
}
