Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:560 Names Offset:64 Exports Count:475 Exports Offset:220368 Imports Count:301 Imports Offset:217694
GUID:AADAD7E64E128855D5284181A999BED3
Generations Count:1
Performing command: 'obj decompile UDebugMenu.UDebugSmallLoadMapButton.Click'
function Click()
{
	local float X;

	LW = UDebugMapListWindow(GetParent(Class'UDebugMenu.UDebugMapListWindow'));
	CW = UDebugMapListCW(LW.ClientArea);
	// End:0x13F
	if(__NFUN_119__(CW, none))
	{
		// End:0x59
		if(__NFUN_114__(CW.MapList.SelectedItem, none))
		{
			return;
		}
		URL = __NFUN_112__(__NFUN_112__(__NFUN_112__("", UDebugMapList(CW.MapList.SelectedItem).MapName), "?Game="), CW.GameCombo.GetValue());
		NetworkName = CW.NetworkCombo.GetValue();
		Root.__NFUN_113__('None');
		// End:0x122
		if(__NFUN_122__(NetworkName, "Listen Server"))
		{
			Root.Master.Travel(__NFUN_112__(__NFUN_112__("", URL), "?Listen"));			
		}
		else
		{
			Root.Master.Travel(URL);
		}
	}
	super(UWindowSmallCloseButton).Click(X, Y);
	return;
}
