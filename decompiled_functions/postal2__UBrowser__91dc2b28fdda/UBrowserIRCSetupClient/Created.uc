Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserIRCSetupClient.Created'
function Created()
{
	local int i;

	bConnected = false;
	super(UWindowWindow).Created();
	SystemPage = UBrowserIRCSystemPage(OwnerWindow);
	ServerCombo = UWindowComboControl(CreateControl(Class'UWindow.UWindowComboControl', 10.0000000, 1.0000000, 280.0000000, 25.0000000));
	ServerCombo.EditBoxWidth = 160.0000000;
	ServerCombo.SetText(ServerText);
	ServerCombo.SetHelpText(ServerHelp);
	ServerCombo.SetFont(9);
	ServerCombo.SetEditable(true);
	i = 0;
	J0xAC:

	// End:0xEE [Loop If]
	if(__NFUN_150__(i, 10))
	{
		// End:0xE4
		if(__NFUN_123__(IRCServerHistory[i], ""))
		{
			ServerCombo.AddItem(IRCServerHistory[i]);
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0xAC;
	}
	RemoveServer = UWindowSmallButton(CreateControl(Class'UWindow.UWindowSmallButton', 310.0000000, 6.0000000, 80.0000000, 20.0000000));
	RemoveServer.WinHeight = 20.0000000;
	RemoveServer.SetText(RemoveServerText);
	RemoveServer.SetHelpText(RemoveServerHelp);
	RemoveServer.SetFont(9);
	TC.R = 230;
	TC.G = 230;
	TC.B = 230;
	TC.A = 255;
	ServerCombo.SetTextColor(TC);
	ServerCombo.SetSelectedIndex(0);
	ChannelCombo = UWindowComboControl(CreateControl(Class'UWindow.UWindowComboControl', 10.0000000, 25.0000000, 280.0000000, 25.0000000));
	ChannelCombo.EditBoxWidth = 160.0000000;
	ChannelCombo.SetText(ChannelText);
	ChannelCombo.SetHelpText(ChannelHelp);
	ChannelCombo.SetFont(9);
	ChannelCombo.SetEditable(true);
	i = 0;
	J0x24B:

	// End:0x28D [Loop If]
	if(__NFUN_150__(i, 10))
	{
		// End:0x283
		if(__NFUN_123__(IRCChannelHistory[i], ""))
		{
			ChannelCombo.AddItem(IRCChannelHistory[i]);
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x24B;
	}
	ChannelCombo.SetSelectedIndex(0);
	ChannelCombo.SetTextColor(TC);
	RemoveChannel = UWindowSmallButton(CreateControl(Class'UWindow.UWindowSmallButton', 310.0000000, 29.0000000, 80.0000000, 20.0000000));
	RemoveChannel.WinHeight = 20.0000000;
	RemoveChannel.SetText(RemoveChannelText);
	RemoveChannel.SetHelpText(RemoveChannelHelp);
	RemoveChannel.SetFont(9);
	ConnectButton = UWindowSmallButton(CreateControl(Class'UWindow.UWindowSmallButton', 465.0000000, 6.0000000, 80.0000000, 20.0000000));
	ConnectButton.bIgnoreLDoubleClick = true;
	ConnectButton.WinHeight = 20.0000000;
	ConnectButton.SetFont(9);
	ConnectButton.SetText(ConnectText);
	ConnectButton.SetHelpText(ConnectHelp);
	JoinChannel = UWindowSmallButton(CreateControl(Class'UWindow.UWindowSmallButton', 465.0000000, 29.0000000, 80.0000000, 20.0000000));
	JoinChannel.SetText(JoinChannelText);
	JoinChannel.SetHelpText(JoinChannelHelp);
	JoinChannel.bIgnoreLDoubleClick = true;
	JoinChannel.WinHeight = 20.0000000;
	JoinChannel.SetFont(9);
	JoinChannel.HideWindow();
	return;
}
