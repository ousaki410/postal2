Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserMainWindow.OpenURL'
function OpenURL()
{
	local string URL;

	// End:0x42
	if(__NFUN_124__(__NFUN_128__(URL, 7), "http://"))
	{
		GetPlayerOwner().ConsoleCommand(__NFUN_112__("start ", URL));
		Close();
		return;		
	}
	else
	{
		// End:0x77
		if(__NFUN_124__(__NFUN_128__(URL, 9), "postal2://"))
		{
			GetPlayerOwner().ClientTravel(URL, 0, false);			
		}
		else
		{
			GetPlayerOwner().ClientTravel(__NFUN_112__("postal2://", URL), 0, false);
		}
	}
	Close();
	Root.ConsoleClose();
	return;
}
