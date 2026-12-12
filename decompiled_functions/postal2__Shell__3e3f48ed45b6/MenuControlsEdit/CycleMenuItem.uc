Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuControlsEdit.CycleMenuItem'
function CycleMenuItem()
{
	local int offset;

	// End:0x0D
	if(__NFUN_129__(bWindowVisible))
	{
		return;
	}
	CurrentWindow = Root.MouseWindow;
	// End:0xDF
	if(__NFUN_119__(ShellInputControl(CurrentWindow), none))
	{
		// End:0x4A
		if(__NFUN_150__(offset, 0))
		{
			i = offset;			
		}
		else
		{
			i = __NFUN_147__(offset, 1);
		}
		J0x58:

		// End:0x81 [Loop If]
		if(__NFUN_150__(i, 0))
		{
			__NFUN_161__(i, ShellInputControl(CurrentWindow).aInputs.Length);
			// [Loop Continue]
			goto J0x58;
		}
		J0x81:

		// End:0xBD [Loop If]
		if(__NFUN_153__(i, ShellInputControl(CurrentWindow).aInputs.Length))
		{
			__NFUN_162__(i, ShellInputControl(CurrentWindow).aInputs.Length);
			// [Loop Continue]
			goto J0x81;
		}
		NextWindow = ShellInputControl(CurrentWindow).aInputs[i];		
	}
	else
	{
		// End:0x1D2
		if(__NFUN_119__(ShellInputBox(CurrentWindow), none))
		{
			BaseInput = ShellInputBox(CurrentWindow).NotifyControl;
			i = 0;
			J0x10F:

			// End:0x153 [Loop If]
			if(__NFUN_150__(i, BaseInput.aInputs.Length))
			{
				// End:0x149
				if(__NFUN_114__(BaseInput.aInputs[i], CurrentWindow))
				{
					// [Explicit Break]
					goto J0x153;
				}
				__NFUN_165__(i);
				// [Loop Continue]
				goto J0x10F;
			}
			J0x153:

			__NFUN_161__(i, offset);
			J0x15F:

			// End:0x183 [Loop If]
			if(__NFUN_150__(i, 0))
			{
				__NFUN_161__(i, BaseInput.aInputs.Length);
				// [Loop Continue]
				goto J0x15F;
			}
			J0x183:

			// End:0x1B5 [Loop If]
			if(__NFUN_153__(i, BaseInput.aInputs.Length))
			{
				__NFUN_162__(i, BaseInput.aInputs.Length);
				// [Loop Continue]
				goto J0x183;
			}
			NextWindow = BaseInput.aInputs[i];			
		}
		else
		{
			super.CycleMenuItem(offset);
			return;
		}
	}
	// End:0x265
	if(__NFUN_119__(UWindowDialogControl(NextWindow), none))
	{
		YAlign = __NFUN_172__(2.0000000, 3.0000000);
		switch(UWindowDialogControl(NextWindow).Align)
		{
			// End:0x230
			case 0:
				XAlign = __NFUN_172__(1.0000000, 8.0000000);
				// End:0x262
				break;
			// End:0x24A
			case 1:
				XAlign = __NFUN_172__(7.0000000, 8.0000000);
				// End:0x262
				break;
			// End:0xFFFF
			default:
				XAlign = __NFUN_172__(1.0000000, 2.0000000);
				// End:0x262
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
