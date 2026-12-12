Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2310 Names Offset:64 Exports Count:1316 Exports Offset:431068 Imports Count:953 Imports Offset:422504
GUID:0CF5F0CE449FB538E19E01A0D676A120
Generations Count:1
Performing command: 'obj decompile PLGame.TWPPostalDude.CheckDialog'
function CheckDialog()
{
	local bool bSecondWeek;

	// End:0x39
	if(bSecondWeek)
	{
		// End:0x36
		if(__NFUN_114__(DialogClass, DialogClassP2))
		{
			DialogClass = DialogClassPL;
			default.DialogClass = DialogClassPL;
			bChange = true;
		}		
	}
	else
	{
		// End:0x66
		if(__NFUN_114__(DialogClass, DialogClassPL))
		{
			DialogClass = DialogClassP2;
			default.DialogClass = DialogClassP2;
			bChange = true;
		}
	}
	// End:0x99
	if(bChange)
	{
		myDialog = P2GameInfo(Level.Game).GetDialogObj(string(DialogClass));
	}
	return;
}
