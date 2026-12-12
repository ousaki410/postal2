Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuControlsEdit.NextMenuItem'
function NextMenuItem()
{
	local int offset;

	// End:0x0D
	if(__NFUN_129__(bWindowVisible))
	{
		return;
	}
	CurrentWindow = Root.MouseWindow;
	// End:0x3E
	if(__NFUN_114__(ShellInputBox(CurrentWindow), none))
	{
		super.NextMenuItem(offset);
		return;
	}
	BaseInput = ShellInputBox(CurrentWindow).NotifyControl;
	idx = 0;
	J0x5E:

	// End:0xA2 [Loop If]
	if(__NFUN_150__(idx, BaseInput.aInputs.Length))
	{
		// End:0x98
		if(__NFUN_114__(BaseInput.aInputs[idx], CurrentWindow))
		{
			// [Explicit Break]
			goto J0xA2;
		}
		__NFUN_165__(idx);
		// [Loop Continue]
		goto J0x5E;
	}
	J0xA2:

	i = 0;
	J0xA9:

	// End:0xE0 [Loop If]
	if(__NFUN_150__(i, MenuItems.Length))
	{
		// End:0xD6
		if(__NFUN_114__(MenuItems[i].Window, BaseInput))
		{
			// [Explicit Break]
			goto J0xE0;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0xA9;
	}
	J0xE0:

	__NFUN_161__(i, offset);
	// End:0x109
	if(__NFUN_150__(i, 0))
	{
		i = __NFUN_147__(MenuItems.Length, 1);		
	}
	else
	{
		// End:0x120
		if(__NFUN_153__(i, MenuItems.Length))
		{
			i = 0;
		}
	}
	NextWindow = MenuItems[i].Window;
	// End:0x165
	if(__NFUN_119__(ShellInputControl(NextWindow), none))
	{
		NextWindow = ShellInputControl(NextWindow).aInputs[idx];
	}
	// End:0x1EB
	if(__NFUN_119__(UWindowDialogControl(NextWindow), none))
	{
		YAlign = __NFUN_172__(2.0000000, 3.0000000);
		switch(UWindowDialogControl(NextWindow).Align)
		{
			// End:0x1B6
			case 0:
				XAlign = __NFUN_172__(1.0000000, 8.0000000);
				// End:0x1E8
				break;
			// End:0x1D0
			case 1:
				XAlign = __NFUN_172__(7.0000000, 8.0000000);
				// End:0x1E8
				break;
			// End:0xFFFF
			default:
				XAlign = __NFUN_172__(1.0000000, 2.0000000);
				// End:0x1E8
				break;
				break;
		}		
	}
	else
	{
		XAlign = __NFUN_172__(1.0000000, 8.0000000);
		YAlign = __NFUN_172__(2.0000000, 3.0000000);
	}
	NextWindow.WindowToGlobal(__NFUN_171__(NextWindow.WinWidth, XAlign), __NFUN_171__(NextWindow.WinHeight, YAlign), MouseX, MouseY);
	IntMouseX = int(MouseX);
	IntMouseY = int(MouseY);
	Root.MoveMouse(MouseX, MouseY);
	GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("SETMOUSE", string(IntMouseX)), string(IntMouseY)));
	return;
}
