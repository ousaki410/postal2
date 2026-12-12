Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserOpenCW.OpenURL'
function OpenURL()
{
	local int i;

	URL = OpenCombo.GetValue();
	// End:0x32
	if(__NFUN_122__(URL, ""))
	{
		OpenCombo.BringToFront();
		return;
	}
	i = 0;
	J0x39:

	// End:0x6C [Loop If]
	if(__NFUN_150__(i, 10))
	{
		// End:0x62
		if(__NFUN_124__(OpenHistory[i], URL))
		{
			HistoryItem = true;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x39;
	}
	// End:0x177
	if(__NFUN_129__(HistoryItem))
	{
		OpenCombo.InsertItem(URL);
		J0x8B:

		// End:0xE0 [Loop If]
		if(__NFUN_151__(OpenCombo.List.Items.Count(), 10))
		{
			OpenCombo.List.Items.Last.Remove();
			// [Loop Continue]
			goto J0x8B;
		}
		item = UWindowComboListItem(OpenCombo.List.Items.Next);
		i = 0;
		J0x112:

		// End:0x177 [Loop If]
		if(__NFUN_150__(i, 10))
		{
			// End:0x15F
			if(__NFUN_119__(item, none))
			{
				OpenHistory[i] = item.Value;
				item = UWindowComboListItem(item.Next);
				// [Explicit Continue]
				goto J0x16D;
			}
			OpenHistory[i] = "";
			J0x16D:

			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x112;
		}
	}
	__NFUN_536__();
	OpenCombo.ClearValue();
	GetParent(Class'UWindow.UWindowFramedWindow').Close();
	UBrowserMainWindow(ParentWindow.OwnerWindow).OpenURL(URL);
	return;
}
