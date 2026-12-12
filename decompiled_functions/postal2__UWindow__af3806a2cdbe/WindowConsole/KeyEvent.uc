Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.WindowConsole.KeyEvent'
function KeyEvent()
{
	local byte Key;

	k = Key;
	switch(Action)
	{
		// End:0x78
		case 1:
			switch(k)
			{
				// End:0x3E
				case 27:
					// End:0x2E
					if(bLocked)
					{
						return true;
					}
					bQuickKeyEnable = false;
					LaunchUWindow();
					return true;
				// End:0x72
				case ConsoleKey:
					// End:0x51
					if(bLocked)
					{
						return true;
					}
					bQuickKeyEnable = true;
					LaunchUWindow();
					// End:0x70
					if(__NFUN_129__(bShowConsole))
					{
						ShowConsole();
					}
					return true;
				// End:0xFFFF
				default:
					// End:0x7B
					break;
					break;
			}
		// End:0xFFFF
		default:
			return false;
			break;
	}
	return;
}
