Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowRootWindow.UWindows.KeyEvent'
function KeyEvent()
{
	local byte Key;

	k = Key;
	// End:0x25
	if(HandleJoystick(Key, Action, Delta))
	{
		return true;
	}
	switch(Action)
	{
		// End:0xCF
		case 3:
			switch(k)
			{
				// End:0x46
				case 27:
					CloseActiveWindow();
					// End:0xCC
					break;
				// End:0x68
				case 1:
					WindowEvent(1, none, MouseX, MouseY, int(k));
					// End:0xCC
					break;
				// End:0x8A
				case 2:
					WindowEvent(5, none, MouseX, MouseY, int(k));
					// End:0xCC
					break;
				// End:0xAC
				case 4:
					WindowEvent(3, none, MouseX, MouseY, int(k));
					// End:0xCC
					break;
				// End:0xFFFF
				default:
					WindowEvent(6, none, MouseX, MouseY, int(k));
					// End:0xCC
					break;
					break;
			}
			goto J0x1BB;
		// End:0x164
		case 1:
			switch(k)
			{
				// End:0xFD
				case 1:
					WindowEvent(0, none, MouseX, MouseY, int(k));
					// End:0x161
					break;
				// End:0x11F
				case 2:
					WindowEvent(4, none, MouseX, MouseY, int(k));
					// End:0x161
					break;
				// End:0x141
				case 4:
					WindowEvent(2, none, MouseX, MouseY, int(k));
					// End:0x161
					break;
				// End:0xFFFF
				default:
					WindowEvent(7, none, MouseX, MouseY, int(k));
					// End:0x161
					break;
					break;
			}
			goto J0x1BB;
		// End:0x1B5
		case 4:
			switch(Key)
			{
				// End:0x191
				case 228:
					MouseX = __NFUN_174__(MouseX, __NFUN_171__(MouseScale, Delta));
					// End:0x1B5
					break;
				// End:0x1B2
				case 229:
					MouseY = __NFUN_175__(MouseY, __NFUN_171__(MouseScale, Delta));
					// End:0x1B5
					break;
				// End:0xFFFF
				default:
					break;
			}
		// End:0xFFFF
		default:
			// End:0x1BB
			break;
			break;
	}
	J0x1BB:

	return true;
	return;
}
