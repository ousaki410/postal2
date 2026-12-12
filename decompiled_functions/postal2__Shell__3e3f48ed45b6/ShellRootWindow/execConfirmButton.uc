Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.ShellRootWindow.execConfirmButton'
function execConfirmButton()
{
	local @NULL CurrentWindow;

	// End:0x13
	if(bHandledConfirm)
	{
		bHandledConfirm = false;
		return;
	}
	CurrentWindow = MouseWindow;
	// End:0x2B
	if(__NFUN_114__(ModalWindow, none))
	{
		return;
	}
	// End:0xA3
	if(__NFUN_114__(UWindowButton(CurrentWindow), none))
	{
		// End:0x91
		if(__NFUN_119__(UWindowMessageBox(ModalWindow), none))
		{
			Box = UWindowMessageBox(ModalWindow);
			BoxCW = UWindowMessageBoxCW(Box.ClientArea);
			Box.Result = BoxCW.EnterResult;
		}
		ModalWindow.Close();		
	}
	else
	{
		CurrentWindow.GlobalToWindow(Root.MouseX, Root.MouseY, MouseX, MouseY);
		CurrentWindow.LMouseDown(MouseX, MouseY);
		CurrentWindow.LMouseUp(MouseX, MouseY);
	}
	return;
}
