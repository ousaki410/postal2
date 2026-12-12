Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.xPatchPageClassic.MessageBoxDone'
function MessageBoxDone()
{
	local @NULL W;

	super.MessageBoxDone(W, Result);
	// End:0x65
	if(__NFUN_114__(W, DisableConfirmationBox))
	{
		switch(Result)
		{
			// End:0x5A
			case 1:
				GetGameSingle().ToggleClassicMode();
				DisableInfoBox = MessageBox(InfoTitle, MapChangeText, 2, 3, 3);
				// End:0x65
				break;
			// End:0x62
			case 2:
				// End:0x65
				break;
			// End:0xFFFF
			default:
				break;
		}
	}
	else
	{
		// End:0x7A
		if(__NFUN_114__(W, DisableInfoBox))
		{
			Close();
		}
		return;
	}
}
