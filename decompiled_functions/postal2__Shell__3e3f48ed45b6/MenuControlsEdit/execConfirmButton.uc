Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuControlsEdit.execConfirmButton'
function execConfirmButton()
{
	// End:0x0D
	if(__NFUN_119__(winFocused, none))
	{
		return;
	}
	// End:0x50
	if(__NFUN_119__(ShellInputBox(Root.MouseWindow), none))
	{
		ShellInputBox(Root.MouseWindow).Notify(2);
		bRejectNextInput = true;		
	}
	else
	{
		super.execConfirmButton();
	}
	return;
}
