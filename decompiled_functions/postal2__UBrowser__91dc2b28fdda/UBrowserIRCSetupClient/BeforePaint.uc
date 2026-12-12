Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserIRCSetupClient.BeforePaint'
function BeforePaint()
{
	local @NULL C;

	super(UWindowWindow).BeforePaint(C, X, Y);
	// End:0xC8
	if(__NFUN_243__(bConnected, SystemPage.bConnected))
	{
		bConnected = SystemPage.bConnected;
		// End:0x91
		if(SystemPage.bConnected)
		{
			ConnectButton.SetText(DisconnectText);
			ConnectButton.SetHelpText(DisconnectHelp);
			JoinChannel.ShowWindow();			
		}
		else
		{
			ConnectButton.SetText(ConnectText);
			ConnectButton.SetHelpText(ConnectHelp);
			JoinChannel.HideWindow();
		}
	}
	ServerCombo.SetTextColor(TC);
	ChannelCombo.SetTextColor(TC);
	ConnectButton.AutoWidth(C);
	JoinChannel.AutoWidth(C);
	RemoveServer.AutoWidth(C);
	RemoveChannel.AutoWidth(C);
	return;
}
