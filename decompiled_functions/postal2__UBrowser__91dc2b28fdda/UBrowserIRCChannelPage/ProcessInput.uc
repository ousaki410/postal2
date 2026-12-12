Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserIRCChannelPage.ProcessInput'
function ProcessInput()
{
	local string Text;

	// End:0x5A
	if(__NFUN_124__(__NFUN_128__(Text, 4), "/me "))
	{
		ChannelAction(SystemPage.NickName, __NFUN_127__(Text, 4));
		SystemPage.Link.SendChannelAction(ChannelName, __NFUN_127__(Text, 4));		
	}
	else
	{
		// End:0x81
		if(__NFUN_122__(__NFUN_128__(Text, 1), "/"))
		{
			SystemPage.ProcessInput(Text);			
		}
		else
		{
			// End:0xC8
			if(__NFUN_123__(Text, ""))
			{
				ChannelText(SystemPage.NickName, Text);
				SystemPage.Link.SendChannelText(ChannelName, Text);
			}
		}
	}
	return;
}
