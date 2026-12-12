Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowRootWindow.WindowEvent'
function WindowEvent()
{
	local byte Msg;

	switch(Msg)
	{
		// End:0x29
		case 7:
			// End:0x26
			if(HotKeyDown(Key, X, Y))
			{
				return;
			}
			// End:0x4E
			break;
		// End:0x4B
		case 6:
			// End:0x48
			if(HotKeyUp(Key, X, Y))
			{
				return;
			}
			// End:0x4E
			break;
		// End:0xFFFF
		default:
			break;
	}
	super.WindowEvent(Msg, C, X, Y, Key);
	return;
}
