Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserIRCLink.LoggingIn.ProcessInput'
function ProcessInput()
{
	local string Line;

	temp = ParseDelimited(Line, " ", 2);
	// End:0x57
	if(__NFUN_122__(ParseDelimited(Line, " ", 1), "ERROR"))
	{
		SystemPage.SystemText(ChopLeft(ParseDelimited(Line, ":", 2, true)));
	}
	// End:0x8F
	if(__NFUN_122__(temp, "433"))
	{
		SystemPage.SystemText(ChopLeft(ParseDelimited(Line, " ", 3, true)));		
	}
	else
	{
		// End:0xC9
		if(__NFUN_155__(int(temp), 0))
		{
			SystemPage.SystemText(ChopLeft(ParseDelimited(Line, " ", 3, true)));
			__NFUN_113__('LoggedIn');
		}
	}
	global.ProcessInput(Line);
	return;
}
