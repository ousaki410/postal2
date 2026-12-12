Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuSave.MessageBoxDone'
function MessageBoxDone()
{
	local @NULL W;

	super.MessageBoxDone(W, Result);
	// End:0x4F
	if(__NFUN_114__(W, SaveConfirmationBox))
	{
		switch(Result)
		{
			// End:0x39
			case 1:
				SaveSlot(iCurSlot);
				// End:0x44
				break;
			// End:0x41
			case 2:
				// End:0x44
				break;
			// End:0xFFFF
			default:
				break;
		}
		iCurSlot = -1;
	}
	// End:0x6D
	if(__NFUN_114__(W, SaveCompleteBox))
	{
		// End:0x6D
		if(IsGameMenu())
		{
			HideMenu();
		}
	}
	return;
}
