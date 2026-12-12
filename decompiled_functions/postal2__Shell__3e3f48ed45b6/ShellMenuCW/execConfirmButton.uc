Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.ShellMenuCW.execConfirmButton'
function execConfirmButton()
{
	local @NULL CurrentWindow;

	CurrentWindow = Root.MouseWindow;
	// End:0x3C
	if(__NFUN_130__(__NFUN_129__(bWindowVisible), __NFUN_114__(ShellRootWindow(Root).openWindow, none)))
	{
		return;
	}
	CurrentWindow.GlobalToWindow(Root.MouseX, Root.MouseY, MouseX, MouseY);
	// End:0x95
	if(__NFUN_132__(__NFUN_119__(UWindowEditBox(CurrentWindow), none), __NFUN_119__(UWindowComboButton(CurrentWindow), none)))
	{
		return;
	}
	// End:0xC1
	if(__NFUN_119__(ShellMenuChoice(CurrentWindow), none))
	{
		CurrentWindow.Click(MouseX, MouseY);		
	}
	else
	{
		// End:0x121
		if(__NFUN_119__(UMenuMutatorListBox(CurrentWindow), none))
		{
			UWindowListBox(CurrentWindow).SetSelected(MouseX, MouseY);
			CurrentWindow.DoubleClick(MouseX, MouseY);
			ShellRootWindow(Root).bHandledConfirm = true;			
		}
		else
		{
			// End:0x168
			if(__NFUN_119__(UWindowListBox(CurrentWindow), none))
			{
				UWindowListBox(CurrentWindow).SetSelected(MouseX, MouseY);
				ShellRootWindow(Root).bHandledConfirm = true;				
			}
			else
			{
				CurrentWindow.LMouseDown(MouseX, MouseY);
				CurrentWindow.LMouseUp(MouseX, MouseY);
				ShellRootWindow(Root).bHandledConfirm = true;
			}
		}
	}
	return;
}
