Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserIRCSetupClient.SaveServerCombo'
function SaveServerCombo()
{
	local @NULL item;

	ServerCombo.RemoveItem(ServerCombo.FindItemIndex(ServerCombo.GetValue()));
	ServerCombo.InsertItem(ServerCombo.GetValue());
	J0x4B:

	// End:0xA0 [Loop If]
	if(__NFUN_151__(ServerCombo.List.Items.Count(), 10))
	{
		ServerCombo.List.Items.Last.Remove();
		// [Loop Continue]
		goto J0x4B;
	}
	item = UWindowComboListItem(ServerCombo.List.Items.Next);
	i = 0;
	J0xD2:

	// End:0x137 [Loop If]
	if(__NFUN_150__(i, 10))
	{
		// End:0x11F
		if(__NFUN_119__(item, none))
		{
			IRCServerHistory[i] = item.Value;
			item = UWindowComboListItem(item.Next);
			// [Explicit Continue]
			goto J0x12D;
		}
		IRCServerHistory[i] = "";
		J0x12D:

		__NFUN_165__(i);
		// [Loop Continue]
		goto J0xD2;
	}
	return;
}
