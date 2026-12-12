Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserOpenCW.Created'
function Created()
{
	local float EditWidth;

	super(UWindowWindow).Created();
	EditWidth = __NFUN_175__(WinWidth, float(140));
	OpenCombo = UWindowComboControl(CreateControl(Class'UWindow.UWindowComboControl', 20.0000000, 20.0000000, EditWidth, 25.0000000));
	OpenCombo.SetText(OpenText);
	OpenCombo.SetHelpText(OpenHelp);
	OpenCombo.SetFont(9);
	OpenCombo.SetEditable(true);
	i = 0;
	J0x91:

	// End:0xD3 [Loop If]
	if(__NFUN_150__(i, 10))
	{
		// End:0xC9
		if(__NFUN_123__(OpenHistory[i], ""))
		{
			OpenCombo.AddItem(OpenHistory[i]);
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x91;
	}
	TC.R = 0;
	TC.G = 0;
	TC.B = 0;
	TC.A = 255;
	OpenCombo.SetTextColor(TC);
	return;
}
