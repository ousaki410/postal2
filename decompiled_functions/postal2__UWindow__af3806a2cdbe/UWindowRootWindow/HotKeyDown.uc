Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowRootWindow.HotKeyDown'
function HotKeyDown()
{
	local int Key;

	L = UWindowHotkeyWindowList(HotkeyWindows.Next);
	J0x19:

	// End:0x82 [Loop If]
	if(__NFUN_119__(L, none))
	{
		// End:0x66
		if(__NFUN_130__(__NFUN_119__(L.Window, self), L.Window.HotKeyDown(Key, X, Y)))
		{
			return true;
		}
		L = UWindowHotkeyWindowList(L.Next);
		// [Loop Continue]
		goto J0x19;
	}
	return false;
	return;
}
