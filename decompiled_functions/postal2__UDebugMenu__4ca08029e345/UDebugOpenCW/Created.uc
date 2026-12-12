Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:560 Names Offset:64 Exports Count:475 Exports Offset:220368 Imports Count:301 Imports Offset:217694
GUID:AADAD7E64E128855D5284181A999BED3
Generations Count:1
Performing command: 'obj decompile UDebugMenu.UDebugOpenCW.Created'
function Created()
{
	local float EditWidth;

	super(UWindowWindow).Created();
	EditWidth = __NFUN_175__(WinWidth, float(40));
	OpenCombo = UWindowComboControl(CreateControl(Class'UWindow.UWindowComboControl', 20.0000000, 20.0000000, EditWidth, 1.0000000));
	OpenCombo.SetText(OpenText);
	OpenCombo.SetHelpText(OpenHelp);
	OpenCombo.SetFont(0);
	OpenCombo.SetEditable(true);
	OpenCombo.EditBoxWidth = __NFUN_175__(OpenCombo.WinWidth, float(40));
	i = 0;
	J0xB3:

	// End:0xF5 [Loop If]
	if(__NFUN_150__(i, 10))
	{
		// End:0xEB
		if(__NFUN_123__(OpenHistory[i], ""))
		{
			OpenCombo.AddItem(OpenHistory[i]);
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0xB3;
	}
	return;
}
