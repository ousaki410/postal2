Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowHotkeyWindowList.FindWindow'
function FindWindow()
{
	local @NULL W;

	L = UWindowHotkeyWindowList(Next);
	J0x10:

	// End:0x55 [Loop If]
	if(__NFUN_119__(L, none))
	{
		// End:0x39
		if(__NFUN_114__(L.Window, W))
		{
			return L;
		}
		L = UWindowHotkeyWindowList(L.Next);
		// [Loop Continue]
		goto J0x10;
	}
	return none;
	return;
}
