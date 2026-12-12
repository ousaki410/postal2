Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserIRCSetupClient.Notify'
function Notify()
{
	local @NULL C;

	super.Notify(C, E);
	switch(E)
	{
		// End:0xE1
		case 2:
			switch(C)
			{
				// End:0x58
				case ConnectButton:
					// End:0x4F
					if(SystemPage.bConnected)
					{
						SystemPage.Disconnect();						
					}
					else
					{
						JoinIRCServer();
					}
					// End:0xDE
					break;
				// End:0x69
				case JoinChannel:
					JoinIRCChannel();
					// End:0xDE
					break;
				// End:0xA2
				case RemoveServer:
					ServerCombo.RemoveItem(ServerCombo.GetSelectedIndex());
					ServerCombo.SetSelectedIndex(0);
					// End:0xDE
					break;
				// End:0xDB
				case RemoveChannel:
					ChannelCombo.RemoveItem(ChannelCombo.GetSelectedIndex());
					ChannelCombo.SetSelectedIndex(0);
					// End:0xDE
					break;
				// End:0xFFFF
				default:
					break;
			}
			// End:0x118
			break;
		// End:0x115
		case 7:
			switch(C)
			{
				// End:0xFE
				case ServerCombo:
					JoinIRCServer();
					// End:0x112
					break;
				// End:0x10F
				case ChannelCombo:
					JoinIRCChannel();
					// End:0x112
					break;
				// End:0xFFFF
				default:
					break;
			}
			// End:0x118
			break;
		// End:0xFFFF
		default:
			break;
	}
	return;
}
