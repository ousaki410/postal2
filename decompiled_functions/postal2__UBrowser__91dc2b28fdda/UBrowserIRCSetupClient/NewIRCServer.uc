Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserIRCSetupClient.NewIRCServer'
function NewIRCServer()
{
	local string S;

	// End:0xB4
	if(__NFUN_130__(__NFUN_154__(ServerCombo.List.Items.Count(), 1), __NFUN_123__(ServerCombo.GetValue(), S)))
	{
		__NFUN_231__(__NFUN_112__("Received new IRC server from UpdateServer: ", S));
		ServerCombo.Clear();
		ServerCombo.AddItem(S);
		ServerCombo.SetSelectedIndex(0);
		SaveServerCombo();
		__NFUN_536__();
	}
	return;
}
