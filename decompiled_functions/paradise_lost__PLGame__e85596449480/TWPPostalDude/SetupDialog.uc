Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2310 Names Offset:64 Exports Count:1316 Exports Offset:431068 Imports Count:953 Imports Offset:422504
GUID:0CF5F0CE449FB538E19E01A0D676A120
Generations Count:1
Performing command: 'obj decompile PLGame.TWPPostalDude.SetupDialog'
function SetupDialog()
{
	SetDialogClass();
	// End:0x77
	if(__NFUN_119__(P2GameInfo(Level.Game), none))
	{
		myDialog = P2GameInfo(Level.Game).GetDialogObj(string(DialogClass));
		// End:0x77
		if(__NFUN_114__(myDialog, none))
		{
			__NFUN_232__(__NFUN_112__("Couldn't load dialog: ", string(DialogClass)));
		}
	}
	return;
}
