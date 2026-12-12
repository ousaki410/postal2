Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowHTMLTextArea.ProcessURL'
function ProcessURL()
{
	local string URL;

	__NFUN_231__(__NFUN_112__(__NFUN_112__("Clicked Link: >>", URL), "<<"));
	// End:0x58
	if(__NFUN_124__(__NFUN_128__(URL, 7), "mailto:"))
	{
		GetPlayerOwner().ConsoleCommand(__NFUN_112__("start ", URL));
	}
	// End:0x8F
	if(__NFUN_124__(__NFUN_128__(URL, 7), "http://"))
	{
		GetPlayerOwner().ConsoleCommand(__NFUN_112__("start ", URL));
	}
	// End:0xC7
	if(__NFUN_124__(__NFUN_128__(URL, 8), "https://"))
	{
		GetPlayerOwner().ConsoleCommand(__NFUN_112__("start ", URL));
	}
	// End:0xFD
	if(__NFUN_124__(__NFUN_128__(URL, 6), "ftp://"))
	{
		GetPlayerOwner().ConsoleCommand(__NFUN_112__("start ", URL));
	}
	// End:0x136
	if(__NFUN_124__(__NFUN_128__(URL, 9), "telnet://"))
	{
		GetPlayerOwner().ConsoleCommand(__NFUN_112__("start ", URL));
	}
	// End:0x16F
	if(__NFUN_124__(__NFUN_128__(URL, 9), "gopher://"))
	{
		GetPlayerOwner().ConsoleCommand(__NFUN_112__("start ", URL));
	}
	// End:0x1AA
	if(__NFUN_124__(__NFUN_128__(URL, 4), "www."))
	{
		GetPlayerOwner().ConsoleCommand(__NFUN_112__("start http://", URL));
	}
	// End:0x1E7
	if(__NFUN_124__(__NFUN_128__(URL, 4), "ftp."))
	{
		GetPlayerOwner().ConsoleCommand(__NFUN_112__("start ftp://", URL));		
	}
	else
	{
		// End:0x20C
		if(__NFUN_124__(__NFUN_128__(URL, 10), "postal2://"))
		{
			LaunchUnrealURL(URL);
		}
	}
	return;
}
