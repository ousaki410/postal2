Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserIRCSystemPage.CheckAway'
function CheckAway()
{
	local string URL;

	// End:0xA7
	if(bConnected)
	{
		bAway = true;
		URL = GetLevel().GetAddressURL();
		// End:0x5C
		if(__NFUN_151__(__NFUN_126__(URL, ":"), 0))
		{
			Link.SetAway(__NFUN_112__("postal2://", URL));			
		}
		else
		{
			// End:0x8E
			if(__NFUN_129__(Root.bWindowVisible))
			{
				Link.SetAway("local game");				
			}
			else
			{
				Link.SetAway("in menus");
			}
		}
	}
	return;
}
