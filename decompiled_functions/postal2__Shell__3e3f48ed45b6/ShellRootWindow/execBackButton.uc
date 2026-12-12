Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.ShellRootWindow.execBackButton'
function execBackButton()
{
	local @NULL CurrentWindow;

	CurrentWindow = MouseWindow;
	// End:0x18
	if(__NFUN_114__(ModalWindow, none))
	{
		return;
	}
	// End:0x169
	if(__NFUN_114__(UWindowButton(CurrentWindow), none))
	{
		// End:0x169
		if(__NFUN_119__(UWindowMessageBox(ModalWindow), none))
		{
			Box = UWindowMessageBox(ModalWindow);
			BoxCW = UWindowMessageBoxCW(Box.ClientArea);
			switch(BoxCW.Buttons)
			{
				// End:0xB7
				case 3:
					// End:0xA3
					if(__NFUN_154__(int(BoxCW.EnterResult), int(4)))
					{
						Box.Result = 1;						
					}
					else
					{
						Box.Result = 4;
					}
					// End:0x15A
					break;
				// End:0xFD
				case 0:
					// End:0xE9
					if(__NFUN_154__(int(BoxCW.EnterResult), int(1)))
					{
						Box.Result = 2;						
					}
					else
					{
						Box.Result = 1;
					}
					// End:0x15A
					break;
				// End:0x143
				case 1:
					// End:0x12F
					if(__NFUN_154__(int(BoxCW.EnterResult), int(3)))
					{
						Box.Result = 4;						
					}
					else
					{
						Box.Result = 3;
					}
					// End:0x15A
					break;
				// End:0xFFFF
				default:
					Box.Result = 3;
					// End:0x15A
					break;
					break;
			}
			ModalWindow.Close();
		}
	}
	return;
}
