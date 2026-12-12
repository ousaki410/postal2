Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.ShellMenuCW.SnapCursorTo'
function SnapCursorTo()
{
	local @NULL SnapTo;

	// End:0x86
	if(__NFUN_119__(UWindowDialogControl(SnapTo), none))
	{
		YAlign = __NFUN_172__(2.0000000, 3.0000000);
		switch(UWindowDialogControl(SnapTo).Align)
		{
			// End:0x51
			case 0:
				XAlign = __NFUN_172__(1.0000000, 8.0000000);
				// End:0x83
				break;
			// End:0x6B
			case 1:
				XAlign = __NFUN_172__(7.0000000, 8.0000000);
				// End:0x83
				break;
			// End:0xFFFF
			default:
				XAlign = __NFUN_172__(1.0000000, 2.0000000);
				// End:0x83
				break;
				break;
		}		
	}
	else
	{
		XAlign = __NFUN_172__(1.0000000, 8.0000000);
		YAlign = __NFUN_172__(2.0000000, 3.0000000);
	}
	SnapTo.WindowToGlobal(__NFUN_171__(SnapTo.WinWidth, XAlign), __NFUN_171__(SnapTo.WinHeight, YAlign), MouseX, MouseY);
	IntMouseX = int(MouseX);
	IntMouseY = int(MouseY);
	Root.MoveMouse(MouseX, MouseY);
	// End:0x156
	if(PlatformIsWindows())
	{
		GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("SETMOUSE", string(IntMouseX)), string(IntMouseY)));
	}
	return;
}
