Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.WindowConsole.UWindow.KeyEvent'
function KeyEvent()
{
	local byte Key;

	k = Key;
	switch(Action)
	{
		// End:0xF7
		case 3:
			switch(k)
			{
				// End:0x54
				case 1:
					// End:0x51
					if(__NFUN_119__(Root, none))
					{
						Root.WindowEvent(1, none, MouseX, MouseY, int(k));
					}
					// End:0xF4
					break;
				// End:0x8A
				case 2:
					// End:0x87
					if(__NFUN_119__(Root, none))
					{
						Root.WindowEvent(5, none, MouseX, MouseY, int(k));
					}
					// End:0xF4
					break;
				// End:0xC0
				case 4:
					// End:0xBD
					if(__NFUN_119__(Root, none))
					{
						Root.WindowEvent(3, none, MouseX, MouseY, int(k));
					}
					// End:0xF4
					break;
				// End:0xFFFF
				default:
					// End:0xF1
					if(__NFUN_119__(Root, none))
					{
						Root.WindowEvent(6, none, MouseX, MouseY, int(k));
					}
					// End:0xF4
					break;
					break;
			}
			goto J0x2DD;
		// End:0x286
		case 1:
			switch(k)
			{
				// End:0x121
				case 120:
					return global.KeyEvent(Key, Action, Delta);
					// End:0x283
					break;
				// End:0x18B
				case ConsoleKey:
					// End:0x14A
					if(bShowConsole)
					{
						HideConsole();
						// End:0x147
						if(bQuickKeyEnable)
						{
							CloseUWindow();
						}						
					}
					else
					{
						// End:0x165
						if(Root.bAllowConsole)
						{
							ShowConsole();							
						}
						else
						{
							Root.WindowEvent(7, none, MouseX, MouseY, int(k));
						}
					}
					// End:0x283
					break;
				// End:0x1AD
				case 27:
					// End:0x1AA
					if(__NFUN_119__(Root, none))
					{
						Root.CloseActiveWindow();
					}
					// End:0x283
					break;
				// End:0x1E3
				case 1:
					// End:0x1E0
					if(__NFUN_119__(Root, none))
					{
						Root.WindowEvent(0, none, MouseX, MouseY, int(k));
					}
					// End:0x283
					break;
				// End:0x219
				case 2:
					// End:0x216
					if(__NFUN_119__(Root, none))
					{
						Root.WindowEvent(4, none, MouseX, MouseY, int(k));
					}
					// End:0x283
					break;
				// End:0x24F
				case 4:
					// End:0x24C
					if(__NFUN_119__(Root, none))
					{
						Root.WindowEvent(2, none, MouseX, MouseY, int(k));
					}
					// End:0x283
					break;
				// End:0xFFFF
				default:
					// End:0x280
					if(__NFUN_119__(Root, none))
					{
						Root.WindowEvent(7, none, MouseX, MouseY, int(k));
					}
					// End:0x283
					break;
					break;
			}
			goto J0x2DD;
		// End:0x2D7
		case 4:
			switch(Key)
			{
				// End:0x2B3
				case 228:
					MouseX = __NFUN_174__(MouseX, __NFUN_171__(MouseScale, Delta));
					// End:0x2D7
					break;
				// End:0x2D4
				case 229:
					MouseY = __NFUN_175__(MouseY, __NFUN_171__(MouseScale, Delta));
					// End:0x2D7
					break;
				// End:0xFFFF
				default:
					break;
			}
		// End:0xFFFF
		default:
			// End:0x2DD
			break;
			break;
	}
	J0x2DD:

	return true;
	return;
}
